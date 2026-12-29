"""FPGAer Zone Windows game sender."""
import ctypes
from collections import Counter
import core_themes
import io
from zipfile import ZipFile
from pathlib import Path
import queue
import sys
import threading
import tkinter as tk
from tkinter import filedialog, messagebox, simpledialog, ttk

from PIL import Image, ImageOps, ImageTk
from transfer import (ART, TYPES, CatalogRefreshError, core_cover, read_core_package,
                      send_core_package, send_core_cover, ListingUnavailable, inspect, list_sd, list_cores, check_destination, read_firmware,
                      send_game, title_cover, validate_name)
if sys.platform=='win32':
    import windows_files

BG='#0c1019'
PANEL='#171e2c'
TEXT='#f4f7ff'
MUTED='#abb9d0'
ACCENT='#62f2c5'
WARN='#ffc777'
FONT='Microsoft YaHei UI'

class Sender(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title('FPGAer Zone   /   核心与 SD 卡管理')
        self.configure(bg=BG)
        scale=self.winfo_fpixels('1i')/96
        self.geometry(f'{min(int(1180*scale),self.winfo_screenwidth()-48)}x{min(int(792*scale),self.winfo_screenheight()-86)}')
        self.minsize(940,625)
        self.jobs={}
        self.catalog=None
        self.theme_choices={}
        self.pending_art=None
        self.card_path=''
        self.can_list=None
        self.busy=False
        self.events=queue.Queue()
        self.protocol('WM_DELETE_WINDOW',self.close)
        self.option_add('*Font',(FONT,10))
        style=ttk.Style(self)
        style.theme_use('clam')
        style.configure('Treeview',background=PANEL,fieldbackground=PANEL,foreground=TEXT,
                        rowheight=int(34*scale),font=(FONT,10),borderwidth=0,
                        bordercolor=PANEL,lightcolor=PANEL,darkcolor=PANEL)
        style.configure('Vertical.TScrollbar',background='#354660',troughcolor=PANEL,
                        bordercolor=PANEL,lightcolor=PANEL,darkcolor=PANEL,arrowcolor=MUTED)
        style.map('Vertical.TScrollbar',background=[('active','#456177')])
        style.configure('Treeview.Heading',background='#212c41',foreground=MUTED,
                        font=(FONT,10,'bold'),padding=8,borderwidth=0)
        style.map('Treeview.Heading',background=[('active','#263a52')])
        style.map('Treeview',background=[('selected','#24505a')],foreground=[('selected','white')])
        style.configure('TProgressbar',background=ACCENT,troughcolor='#29344a',borderwidth=0)
        style.configure('TCombobox',padding=6,background='#293751',arrowcolor=TEXT,
                        lightcolor=BG,darkcolor=BG,bordercolor=BG)
        style.map('TCombobox',fieldbackground=[('readonly',PANEL)],
                  foreground=[('readonly',TEXT)],selectbackground=[('readonly',PANEL)],
                  selectforeground=[('readonly',TEXT)])
        def frame(parent,bg=BG,**opts):
            return tk.Frame(parent,bg=bg,**opts)
        def label(parent,text,size=10,fg=TEXT,bold=False,**opts):
            return tk.Label(parent,text=text,font=(FONT,size,'bold' if bold else 'normal'),
                            bg=PANEL if isinstance(parent,ttk.Treeview) else parent.cget('bg'),fg=fg,**opts)
        def button(parent,text,fn,primary=False):
            b=tk.Button(parent,text=text,command=fn,relief='flat',bd=0,padx=15,pady=7,
                        font=(FONT,10,'bold'),cursor='hand2',fg=BG if primary else TEXT,
                        bg=ACCENT if primary else '#293751',activebackground='#8afad9',activeforeground=BG)
            return b
        top=frame(self)
        top.pack(fill='x',padx=24,pady=(16,12))
        label(top,'///',19,ACCENT,True).pack(side='left')
        label(top,' FPGAer Zone',17,TEXT,True).pack(side='left')
        label(top,'核心与 SD 卡管理',15,MUTED).pack(side='left',padx=18)
        button(top,'更新固件',self.upgrade).pack(side='right')
        label(top,'在主机选择页按 B 开启接收',10,ACCENT).pack(side='right',padx=14)
        conn=frame(self,PANEL,padx=14,pady=12)
        conn.pack(fill='x',padx=24)
        def field(text,width):
            label(conn,text,fg=MUTED).pack(side='left',padx=(4,9))
            box=tk.Entry(conn,width=width,font=('Consolas',12),bg=BG,fg=TEXT,relief='flat',insertbackground=TEXT)
            box.pack(side='left',ipady=7,padx=(0,14))
            return box
        self.ip=field('主机 IP',16)
        self.ip.insert(0,'192.168.1.222')
        self.pin=field('配对码',12)
        button(conn,'连接 SD 卡',lambda:self.browse('')).pack(side='left')
        self.conn=label(conn,'未连接',fg=MUTED)
        self.conn.pack(side='right',padx=8)
        for box in (self.ip,self.pin):
            var=tk.StringVar(self,value=box.get())
            box.configure(textvariable=var)
            box.var=var
            var.trace_add('write',self.forget_card)
            box.bind('<Return>',lambda e:self.browse(''))
        cores=frame(self,PANEL,padx=14,pady=10)
        cores.pack(fill='x',padx=24,pady=(8,0))
        label(cores,'主机核心',fg=ACCENT,bold=True).pack(side='left',padx=(4,10))
        self.core_choice=ttk.Combobox(cores,state='readonly',width=16,font=(FONT,10))
        self.core_choice.set('连接后获取核心列表')
        self.core_choice.pack(side='left',fill='x',expand=True,padx=(0,8))
        button(cores,'刷新列表',self.refresh_cores).pack(side='left')
        button(cores,'封面主题',self.theme_gallery).pack(side='left',padx=8)
        button(cores,'本地换图',self.change_cover).pack(side='left',padx=(0,8))
        for update,text in [(False,'安装核心'),(True,'更新核心')]:
            menu=tk.Menubutton(cores,text=text+'  ▾',bg='#293751' if update else ACCENT,
                               fg=TEXT if update else BG,activebackground='#8afad9',
                               activeforeground=BG,font=(FONT,10,'bold'),relief='flat',
                               cursor='hand2',padx=12,pady=7)
            choices=tk.Menu(menu,tearoff=False)
            for folder,item in [(False,'选择 ZIP 核心包…'),(True,'选择核心目录…')]:
                choices.add_command(label=item,command=lambda u=update,d=folder:self.choose_package(u,d))
            menu.configure(menu=choices)
            menu.pack(side='left',padx=(8 if update else 0,0))
        tools=frame(self)
        tools.pack(fill='x',padx=24,pady=13)
        label(tools,'游戏类型',fg=MUTED).pack(side='left',padx=(0,10))
        self.kind=ttk.Combobox(tools,values=TYPES,state='readonly',width=17,font=(FONT,10))
        self.kind.current(0)
        self.kind.pack(side='left',padx=(0,10))
        button(tools,'＋ 添加游戏',self.add,True).pack(side='left')
        button(tools,'粘贴文件  Ctrl+V',self.paste).pack(side='left',padx=8)
        button(tools,'移除',self.remove).pack(side='right')
        button(tools,'修改卡上名称',self.rename).pack(side='right',padx=8)
        button(tools,'游戏封面',self.pick).pack(side='right')
        bottom=frame(self)
        bottom.pack(side='bottom',fill='x',padx=24,pady=(12,20))
        button(bottom,'传输到 SD 卡',self.begin,True).pack(side='right',padx=(18,0))
        self.status=label(bottom,'可拖入游戏或 .zfw 固件包，游戏按平台自动归档',fg=MUTED,anchor='w')
        self.status.pack(fill='x')
        self.bar=ttk.Progressbar(bottom,maximum=100)
        self.bar.pack(fill='x',pady=(7,0))
        body=frame(self)
        body.pack(fill='both',expand=True,padx=24)
        card=frame(body,PANEL,width=int(340*scale))
        card.pack(side='left',fill='y',padx=(0,12))
        card.pack_propagate(False)
        nav=frame(card,PANEL)
        nav.pack(fill='x',pady=8,padx=8)
        label(nav,'SD 卡目录',11,TEXT,True).pack(side='left')
        button(nav,'刷新',lambda:self.browse(self.card_path)).pack(side='right')
        button(nav,'上一级',self.parent_folder).pack(side='right',padx=5)
        self.location=label(card,'/mnt/sd/',9,ACCENT,anchor='w',justify='left',wraplength=int(310*scale))
        self.location.pack(fill='x',padx=10,pady=(0,8))
        self.card_info=label(card,'输入配对码后连接 SD 卡',9,MUTED,anchor='w',wraplength=int(310*scale),justify='left')
        self.card_info.pack(side='bottom',fill='x',padx=10,pady=9)
        self.card=ttk.Treeview(card,columns=('file','size'),show='headings',selectmode='browse')
        for key,title,width in [('file','名称',202),('size','大小',92)]:
            self.card.heading(key,text=title,anchor='w')
            self.card.column(key,width=int(width*scale),anchor='w',stretch=(key=='file'))
        self.card.tag_configure('folder',foreground=ACCENT)
        self.card.bind('<<TreeviewSelect>>',self.card_selection)
        self.card.bind('<Double-1>',self.open_folder)
        self.card.bind('<Return>',self.open_folder)
        self.card.bind('<BackSpace>',self.parent_folder)
        scroll=ttk.Scrollbar(card,command=self.card.yview)
        scroll.pack(side='right',fill='y')
        self.card.configure(yscrollcommand=scroll.set)
        self.card.pack(fill='both',expand=True)
        side=frame(body,PANEL,height=int(114*scale),padx=12,pady=8)
        side.pack(side='bottom',fill='x',pady=(10,0))
        side.pack_propagate(False)
        self.art=label(side,'封面预览',10,MUTED)
        self.art.pack(side='left',padx=(0,16))
        self.desc=label(side,'游戏按平台自动归档，浏览目录不会改变写入位置。',10,MUTED,
                        wraplength=int(460*scale),justify='left')
        self.desc.pack(side='left',fill='x')
        self.box=(int(120*scale),int(94*scale))
        self.tree=ttk.Treeview(body,columns=('core','name','cover','state'),show='headings',selectmode='browse')
        for key,title,width in zip(self.tree['columns'],('目标目录','待传输文件','封面','状态'),(148,212,88,80)):
            self.tree.heading(key,text=title,anchor='w')
            self.tree.column(key,width=int(width*scale),minwidth=72,stretch=True,anchor='w')
        scroll=ttk.Scrollbar(body,command=self.tree.yview)
        self.tree.configure(yscrollcommand=scroll.set)
        scroll.pack(side='right',fill='y')
        self.tree.pack(expand=True,fill='both')
        self.tree.tag_configure('missing',foreground=WARN)
        self.tree.tag_configure('ok',foreground=ACCENT)
        self.tree.bind('<<TreeviewSelect>>',self.details)
        self.tree.bind('<Double-1>',lambda e:self.pick())
        self.tree.bind('<Delete>',lambda e:self.remove())
        self.empty=label(self.tree,'从资源管理器拖入文件，或按 Ctrl+V 粘贴\n\n游戏   /   核心 ZIP 或目录   /   签名固件 .zfw',11,MUTED)
        self.empty.configure(bg=PANEL)
        self.empty.place(relx=.5,rely=.53,anchor='center')
        if sys.platform=='win32':
            windows_files.enable_drop(self,self.import_files)
            # Run before Tk's default paste so ordinary text still works in entries.
            self.bind_class('FilePaste','<Control-v>',self.paste)
            self.bind_class('FilePaste','<Control-V>',self.paste)
            def bind_paste(widget):
                widget.bindtags(('FilePaste',)+widget.bindtags())
                for child in widget.winfo_children():bind_paste(child)
            bind_paste(self)
        self.poll_timer=self.after(80,self.poll)

    def paste(self,event=None):
        if sys.platform!='win32':return
        try:paths=windows_files.clipboard_files()
        except OSError as exc:
            messagebox.showwarning('无法读取剪贴板',str(exc))
            return 'break'
        if paths:
            self.import_files(paths)
            return 'break'
        if event is None:
            self.status.configure(text='请在资源管理器中选中文件并按 Ctrl+C')

    def selected_core(self):
        index=self.core_choice.current()
        return self.catalog[index] if self.catalog and index>=0 else None

    def apply_catalog(self,entries,focus=None):
        current=self.selected_core()
        keep=focus or (current.id if current else None)
        labels=[f"{e.id}  ·  {e.title}  /  {'独立' if e.package else '内置'}" for e in entries or ()]
        self.core_choice.configure(values=labels)
        if entries:
            self.core_choice.current(next((i for i,e in enumerate(entries) if e.id==keep),0))
        else:
            self.core_choice.set('连接后获取核心列表')
        selected=self.kind.current()
        old=self.catalog[selected-1].id if self.catalog and selected>0 else None
        self.catalog=entries
        labels=(TYPES[0],)+tuple(e.label for e in entries) if entries else TYPES
        self.kind.configure(values=labels)
        self.kind.current(next((i for i,e in enumerate(entries or (),1) if e.id==old),0))

    def forget_card(self,*_):
        self.apply_catalog(None)
        self.theme_choices.clear()
        self.can_list=None
        self.card_path=''
        self.card.delete(*self.card.get_children())
        self.location.configure(text='/mnt/sd/')
        self.card_info.configure(text='输入配对码后连接 SD 卡')
        self.conn.configure(text='未连接',fg=MUTED)

    def parent_folder(self,event=None):
        self.browse(self.card_path.rpartition('/')[0])

    def card_selection(self,event):
        selection=self.card.selection()
        if selection:
            self.card_info.configure(text=self.card.set(selection[0],'file'))

    def open_folder(self,event):
        item=self.card.identify_row(event.y) if event.type==tk.EventType.ButtonPress else self.card.focus()
        if item and self.card.tag_has('folder',item):
            self.browse('/'.join(filter(None,(self.card_path,item))))

    def show_card(self,path,entries):
        self.can_list=True
        self.card_path=path
        self.location.configure(text='/mnt/sd/'+path)
        self.card.delete(*self.card.get_children())
        self.card.yview_moveto(0)
        # Some FAT mounts map distinct names to identical '?' strings. Keep all
        # rows, and do not navigate a directory whose wire name is ambiguous.
        counts=Counter(entry.name for entry in entries)
        for index,entry in enumerate(entries):
            size=entry.size
            for unit in ('B','KiB','MiB','GiB','TiB'):
                if size<1024:break
                size/=1024
            label='文件夹' if entry.directory else (f'{size:.1f} {unit}' if unit!='B' else f'{size} B')
            ambiguous=counts[entry.name]>1
            iid=f'/duplicate/{index}' if ambiguous else entry.name
            if entry.directory and ambiguous:label='重名目录'
            self.card.insert('','end',iid=iid,values=(entry.name,label),
                             tags=('folder',) if entry.directory and not ambiguous else ())
        self.card_info.configure(text=f'{len(entries)} 项   ·   双击打开文件夹')
        self.conn.configure(text='已连接',fg=ACCENT)
        message=f'已同步 {len(self.catalog)} 个核心，游戏将按所选核心归档' if self.catalog else '旧版固件，使用内置平台列表'
        self.status.configure(text=message)

    def set_busy(self,value):
        self.busy=value
        for box in (self.ip,self.pin):
            box.configure(state='disabled' if value else 'normal',disabledbackground=BG,disabledforeground=MUTED)

    def browse(self,path):
        if self.busy:return
        host=self.ip.get().strip()
        pin=self.pin.get().strip()
        self.set_busy(True)
        self.status.configure(text='正在读取 SD 卡目录…')
        def worker():
            try:
                if not path or self.catalog is None:
                    self.events.put(('catalog',list_cores(host,pin)))
                self.events.put(('listing',path,list_sd(host,pin,path)))
            except ListingUnavailable as exc:self.events.put(('legacy',str(exc)))
            except Exception as exc:self.events.put(('list_error',str(exc)))
            finally:self.events.put(('idle',))
        threading.Thread(target=worker,daemon=True).start()

    def refresh_cores(self):
        if self.busy:return
        host,pin=self.ip.get().strip(),self.pin.get().strip()
        self.set_busy(True)
        self.status.configure(text='正在读取主机核心列表…')
        def worker():
            try:
                self.events.put(('core_list',list_cores(host,pin)))
            except Exception as exc:self.events.put(('core_error',str(exc)))
            finally:self.events.put(('idle',))
        threading.Thread(target=worker,daemon=True).start()

    def has_catalog(self):
        if self.catalog:return True
        messagebox.showinfo('需要主机核心列表','请先输入 IP 和配对码，点击“刷新列表”。\n如果旧固件不支持核心管理，请先升级主机。')
        return False

    def choose_package(self,update,folder):
        if self.busy or not self.has_catalog():return
        if folder:
            path=filedialog.askdirectory(title='选择含 core.json 的目录或单个核心包根目录',mustexist=True)
        else:
            path=filedialog.askopenfilename(title='选择核心包',filetypes=[('ZIP 核心包','*.zip')])
        if path:self.prepare_package(path,update)

    def prepare_package(self,path,update=None):
        if self.busy or not self.has_catalog():return
        try:package=read_core_package(path)
        except Exception as exc:
            messagebox.showerror('核心包读取失败',str(exc));return
        existing=next((e for e in self.catalog if e.id==package.id),None)
        if update is None:update=existing is not None
        if update and not existing:
            messagebox.showwarning('核心尚未安装',f'未发现 {package.id}，请刷新列表或选择“安装核心”。')
            return
        if not update and existing:
            messagebox.showwarning('核心已存在',f'已安装 {package.id}，未覆盖。请使用“更新核心”。')
            return
        action='更新核心' if update else '安装核心'
        description=(f'将覆盖 {existing.id} · {existing.title} 的核心文件。' if existing
                     else f'将在主机新建核心 {package.id}。')
        if package.cover:
            description+='\n同时写入包内主机封面，覆盖已有封面。'
        else:
            description+='\n包内无封面，保留原有主机封面。'
        kind='独立位流和原签名' if package.binary else '映射内置位流'
        description+=f'\n\n{package.name}  /  {package.loader}  /  {kind}'
        if self.confirm_core(action,package.id,description,package.cover):
            if package.cover:self.pending_art=(package.id,None)
            self.start_core_transfer(action,package.id,package,update)

    def theme_gallery(self):
        if self.busy or not self.has_catalog():return
        target=self.selected_core()
        if not target:return
        recommended=core_themes.recommendations(self.catalog,self.theme_choices)[target.id]
        gallery=tk.Toplevel(self,bg=BG,padx=14,pady=10)
        gallery.title('主机封面主题')
        gallery.transient(self)
        gallery.resizable(False,False)
        head=tk.Frame(gallery,bg=BG)
        head.pack(fill='x',padx=4,pady=(0,8))
        tk.Label(head,text=f'{target.id}  /  {target.title}',fg=TEXT,bg=BG,
                 font=(FONT,12,'bold')).pack(side='left')
        tk.Button(head,text='取消',command=gallery.destroy,bg=PANEL,fg=TEXT,relief='flat',
                  padx=12,pady=3).pack(side='right')
        tk.Label(gallery,text='选择一张预览并确认。已用标记仅记录本次连接中成功写入的主题。',
                 bg=BG,fg=MUTED).pack(anchor='w',padx=4,pady=(0,6))
        grid=tk.Frame(gallery,bg=BG)
        grid.pack()
        scale=self.winfo_fpixels('1i')/96
        w=min(int(180*scale),(self.winfo_screenwidth()-160)//5,
              int((self.winfo_screenheight()-220-138*scale)*403/936))
        w=max(96,w)
        photos=[]
        choice=[]
        def choose(index,data):
            choice.append((index,data))
            gallery.destroy()
        for i,label in enumerate(core_themes.NAMES):
            data=core_themes.render_cover(target.id,i)
            with Image.open(io.BytesIO(data)) as img:
                img.thumbnail((w,w*312//403),Image.Resampling.LANCZOS)
                photo=ImageTk.PhotoImage(img)
            photos.append(photo)
            owners=[key for key,idx in self.theme_choices.items() if idx==i and key!=target.id]
            used=self.theme_choices.get(target.id)==i
            mark='已用' if owners else '当前' if used else '推荐' if i==recommended else ''
            color=WARN if owners else ACCENT if used or i==recommended else TEXT
            tile=tk.Button(grid,image=photo,text=label+('  ·  '+mark if mark else ''),
                           compound='top',fg=color,bg=PANEL,activebackground='#24505a',
                           activeforeground=TEXT,padx=3,pady=4,relief='flat',cursor='hand2',
                           command=lambda idx=i,art=data:choose(idx,art))
            tile.grid(row=i//5,column=i%5,padx=4,pady=4)
        gallery.bind('<Escape>',lambda _:gallery.destroy())
        self.wait_dialog(gallery)
        if choice:
            idx,data=choice[0]
            self.offer_cover(target,data,idx)

    def offer_cover(self,target,art,theme=None):
        text=f'将覆盖 {target.id} · {target.title} 的主机封面。\n保留核心文件、游戏及游戏封面。'
        if theme is not None:
            text+='\n主题  ·  '+core_themes.NAMES[theme]
            others=[key for key,idx in self.theme_choices.items() if idx==theme and key!=target.id]
            if others:text+='\n此主题已用于 '+', '.join(others)+'，确认后将重复使用。'
        if self.confirm_core('更换主机封面',target.id,text,art):
            self.pending_art=(target.id,theme)
            self.start_core_transfer('更换主机封面',target.id,art)

    def change_cover(self):
        if self.busy or not self.has_catalog():return
        target=self.selected_core()
        if target is None:
            messagebox.showinfo('更换主机封面','请先选择主机核心。');return
        path=filedialog.askopenfilename(title=f'为 {target.id} 选择主机封面',
                                        filetypes=[('主机封面','*.jpg *.jpeg *.png *.bmp *.webp')])
        if not path:return
        try:art=core_cover(path)
        except Exception as exc:
            messagebox.showerror('封面读取失败',str(exc));return
        self.offer_cover(target,art)

    def confirm_core(self,action,ident,description,art):
        dialog=tk.Toplevel(self,bg=PANEL,padx=24,pady=20)
        dialog.title(action)
        dialog.transient(self)
        dialog.resizable(False,False)
        tk.Label(dialog,text=f'{action}   /   {ident}',fg=ACCENT,bg=PANEL,
                 font=(FONT,15,'bold')).pack(anchor='w')
        tk.Label(dialog,text=self.ip.get().strip()+'\n\n'+description,fg=TEXT,bg=PANEL,
                 wraplength=470,justify='left').pack(anchor='w',pady=12)
        if art:
            with Image.open(io.BytesIO(art)) as img:
                img.thumbnail((310,220))
                preview=ImageTk.PhotoImage(img)
            tk.Label(dialog,image=preview,bg=PANEL).pack(pady=(0,14))
        confirmed=False
        def accept():
            nonlocal confirmed
            confirmed=True
            dialog.destroy()
        tk.Button(dialog,text='确认'+action,command=accept,bg=ACCENT,fg=BG,relief='flat',
                  padx=14,pady=6).pack(side='right')
        cancel=tk.Button(dialog,text='取消',command=dialog.destroy,bg='#293751',fg=TEXT,
                         relief='flat',padx=14,pady=6)
        cancel.pack(side='right',padx=10)
        dialog.bind('<Escape>',lambda _:dialog.destroy())
        self.wait_dialog(dialog,cancel)
        return confirmed

    def wait_dialog(self,dialog,initial=None):
        dialog.update_idletasks()
        x=self.winfo_rootx()+(self.winfo_width()-dialog.winfo_reqwidth())//2
        y=self.winfo_rooty()+(self.winfo_height()-dialog.winfo_reqheight())//2
        dialog.geometry(f'+{max(0,x)}+{max(0,y)}')
        dialog.grab_set()
        (initial or dialog).focus_set()
        self.wait_window(dialog)

    def start_core_transfer(self,action,ident,data,update=False):
        host,pin=self.ip.get().strip(),self.pin.get().strip()
        path=self.card_path if self.can_list else None
        self.set_busy(True)
        self.bar['value']=0
        self.status.configure(text=f'{action} {ident}，正在连接…')
        def worker():
            def progress(n):
                self.events.put(('progress',n,f'{action} {ident}',n))
            try:
                if isinstance(data,bytes):
                    entries=send_core_cover(host,pin,ident,data,progress)
                else:
                    entries=send_core_package(host,pin,data,update,progress)
                self.events.put(('catalog',entries,ident))
                if path is not None:
                    try:self.events.put(('listing',path,list_sd(host,pin,path)))
                    except Exception as exc:self.events.put(('list_error',str(exc)))
                self.events.put(('core_done',action,ident))
            except CatalogRefreshError as exc:self.events.put(('core_partial',str(exc)))
            except Exception as exc:self.events.put(('core_error',str(exc)))
            finally:self.events.put(('idle',))
        threading.Thread(target=worker,daemon=True).start()

    def destroy(self):
        if hasattr(self,'poll_timer'):
            self.after_cancel(self.poll_timer)
        super().destroy()

    def close(self):
        if self.busy:
            messagebox.showinfo('正在传输','请等当前队列结束后再关闭。')
        else:self.destroy()

    def row(self,k):
        g=self.jobs[k]
        tag='ok' if g.state=='已完成' else 'missing' if g.state=='失败' else ''
        self.tree.item(k,values=(g.directory.rstrip('/') or '/  (NES)',g.name,'已选择' if g.cover else '自动生成',g.state or '待传输'),tags=(tag,))
        self.empty.place_forget()

    def select(self,k):
        self.tree.selection_set(k)
        self.tree.focus(k)
        self.tree.see(k)
        self.details()

    def details(self,*_):
        g=self.jobs.get(self.tree.focus())
        self.art.configure(image='',text='封面预览')
        self.desc.configure(text=(g.title+'   ·   '+g.path.name+'\n→ '+g.target+('\n'+g.cover.name if g.cover else '')) if g else '')
        if g:
            try:
                with Image.open(g.cover or title_cover(g)) as im:
                    if im.width*im.height>24000000:raise ValueError()
                    im.thumbnail(self.box)
                    self.image=ImageTk.PhotoImage(ImageOps.exif_transpose(im))
                self.art.configure(image=self.image,text='')
            except Exception:self.art.configure(text='无法预览，请重新选择封面')

    def add(self):
        if self.busy:return
        patterns='*.nes *.gb *.gbc *.gba *.sfc *.smc *.sms *.gg *.sg *.bin *.neo *.zip'
        if self.catalog:
            patterns=' '.join(sorted({'*'+ext for e in self.catalog for ext in e.extensions}|{'*.zip'}))
        files=filedialog.askopenfilenames(title='选择游戏，可多选',filetypes=[('游戏文件',patterns),('全部文件','*.*')])
        self.import_files(files)

    def import_files(self,files):
        if not files or self.grab_current() is not None:return
        if self.busy:
            self.bell()
            self.status.configure(text='正在连接或传输，请完成后重新添加文件')
            return
        paths=[Path(f) for f in files]
        firmware=[p for p in paths if p.suffix.lower()=='.zfw']
        if firmware:
            if len(paths)!=1:
                messagebox.showwarning('请单独发送固件','固件送达后主机会关闭接收。请先传游戏，再单独拖入一个 .zfw 文件。')
                return
            self.upgrade(firmware[0])
            return
        if len(paths)==1 and paths[0].is_dir():
            self.prepare_package(paths[0])
            return
        bad=[];added=[]
        known={(job.path,job.directory) for job in self.jobs.values()}
        choice=self.kind.current()
        selected=self.catalog[choice-1] if self.catalog and choice>0 else choice
        for path in paths:
            try:
                if not path.is_file():raise ValueError('请选择单个或多个文件')
                if path.suffix.lower() in ART and len(paths)>1:continue
                if path.suffix.lower()=='.zip':
                    with ZipFile(path) as z:
                        leaves={i.filename.rsplit('/',1)[-1].lower() for i in z.infolist()}
                        package='core.json' in leaves
                        if not package and leaves & {'cps1.bin','cps15.bin','cps2.bin'} and 'identity.txt' in leaves:
                            raise ValueError('这是 CPS 板测包，请选择含 core.json 和签名的安装包')
                    if package:
                        if len(paths)>1:raise ValueError('请单独添加核心包')
                        self.prepare_package(path)
                        return
                g=inspect(path,selected,self.catalog)
                if (path,g.directory) in known:continue
                k=self.tree.insert('','end')
                self.jobs[k]=g
                known.add((path,g.directory))
                self.row(k)
                added.append(k)
            except Exception as e:bad.append(f'{path.name}  {e}')
        if bad:messagebox.showwarning('部分文件未添加','\n'.join(bad[:8]))
        if added:self.select(added[0])
        self.status.configure(text=f'队列共 {len(self.jobs)} 款   ·   双击游戏可更换封面')

    def pick(self):
        k=self.tree.focus()
        if self.busy or k not in self.jobs:return
        g=self.jobs[k]
        path=filedialog.askopenfilename(title='为 '+g.name+' 选择封面',initialdir=g.path.parent,filetypes=[('图片','*.jpg *.jpeg *.png *.bmp *.webp')])
        if path:
            g.cover=Path(path);g.state=''
            self.row(k);self.details()

    def remove(self):
        k=self.tree.focus()
        if self.busy or k not in self.jobs:return
        self.tree.delete(k);del self.jobs[k]
        if self.jobs:self.select(next(iter(self.jobs)))
        else:
            self.empty.place(relx=.5,rely=.53,anchor='center')
            self.details()
        self.status.configure(text=f'队列共 {len(self.jobs)} 款')

    def rename(self):
        k=self.tree.focus()
        if self.busy or k not in self.jobs:return
        g=self.jobs[k]
        if g.core==6:
            messagebox.showinfo('固定包名','Neo Geo 游戏包需保留固件登记的文件名。')
            return
        s=simpledialog.askstring('修改卡上名称','英文或数字，最多 28 位，不含扩展名',initialvalue=Path(g.name).stem,parent=self)
        if s is None:return
        try:validate_name(s)
        except ValueError as e:messagebox.showwarning('名称不可用',str(e));return
        g.name=s+Path(g.name).suffix
        g.state=''
        self.row(k);self.details()

    def upgrade(self,path=None):
        if self.busy:return
        if path is None:
            path=filedialog.askopenfilename(title='选择已签名的 AX7020 TV11固件',filetypes=[('AX7020 固件包','*.zfw')])
        if not path:return
        try:fw=read_firmware(path)
        except Exception as e:
            messagebox.showerror('固件校验失败',str(e));return
        if not messagebox.askokcancel('发送固件包',f'AX7020 TV11  ·  v{fw.version}  ·  {len(fw.image)/(1<<20):.1f} MiB\n\n签名和文件校验通过。发送后还需在电视上按 A 确认安装。\n安装和重启期间请勿断电。'):
            return
        host=self.ip.get().strip();pin=self.pin.get().strip()
        self.set_busy(True)
        self.bar['value']=0
        self.status.configure(text='正在连接主机…')
        def worker():
            last=-1
            def progress(n):
                nonlocal last
                if n!=last:
                    last=n
                    self.events.put(('progress',n,f'AX7020 固件 v{fw.version}',n))
            try:
                send_game(host,pin,fw,progress)
                self.events.put(('sent_fw',))
            except Exception as exc:self.events.put(('fw_error',str(exc)))
            finally:self.events.put(('idle',))
        threading.Thread(target=worker,daemon=True).start()

    def begin(self):
        if self.busy:return
        todo=[(k,g) for k,g in self.jobs.items() if g.state!='已完成']
        if not todo:
            messagebox.showinfo('游戏传输','请先添加待传输游戏。');return
        targets=set()
        for k,g in todo:
            pair=(g.directory,Path(g.name).stem.lower())
            if pair in targets:
                self.select(k)
                messagebox.showwarning('名称冲突','同一主机的游戏重名，请修改卡上名称。');return
            targets.add(pair)
        refresh=self.can_list is not False
        path=self.card_path
        host=self.ip.get().strip();pin=self.pin.get().strip()
        self.set_busy(True)
        self.bar['value']=0
        self.conn.configure(text='正在连接',fg=MUTED)
        self.status.configure(text='正在验证主机和配对码…')
        def worker():
            try:
                entries=list_cores(host,pin)
                self.events.put(('catalog',entries))
                for _,game in todo:check_destination(game,entries)
                self.events.put(('connected',))
                errors=[]
                for i,(k,g) in enumerate(todo):
                    self.events.put(('state',k,'传输中'))
                    try:
                        previous=-1
                        def update(n):
                            nonlocal previous
                            if previous!=n:
                                previous=n
                                self.events.put(('progress',(i*100+n)/len(todo),g.name,n))
                        send_game(host,pin,g,update)
                        self.events.put(('state',k,'已完成'))
                    except Exception as e:
                        self.events.put(('state',k,'失败'))
                        errors.append(g.name+'  '+str(e))
                        if isinstance(e,(ConnectionError,TimeoutError)):break
                if refresh and len(errors)<len(todo):
                    try:self.events.put(('listing',path,list_sd(host,pin,path)))
                    except ListingUnavailable as exc:self.events.put(('legacy',str(exc)))
                    except Exception as exc:self.events.put(('list_error',str(exc)))
                self.events.put(('summary',errors))
            except Exception as e:self.events.put(('error',str(e)))
            finally:self.events.put(('idle',))
        threading.Thread(target=worker,daemon=True).start()

    def poll(self):
        while not self.events.empty():
            t,*v=self.events.get()
            if t=='idle':
                self.pending_art=None
                self.set_busy(False)
            elif t=='catalog':self.apply_catalog(*v)
            elif t=='core_list':
                self.apply_catalog(v[0])
                if self.catalog:
                    self.conn.configure(text='已连接',fg=ACCENT)
                    self.status.configure(text=f'已同步 {len(self.catalog)} 个核心')
                else:
                    self.conn.configure(text='旧版固件',fg=WARN)
                    self.status.configure(text='主机不支持核心管理，请先升级固件。仍可使用原有游戏传输功能。')
            elif t=='core_partial':
                self.apply_catalog(None)
                self.status.configure(text='已写入，请刷新列表核对')
                messagebox.showwarning('已写入，刷新失败',v[0])
            elif t=='core_error':
                self.status.configure(text=v[0])
                messagebox.showerror('核心管理失败',v[0])
            elif t=='core_done':
                if self.pending_art:
                    ident,idx=self.pending_art
                    if idx is None:self.theme_choices.pop(ident,None)
                    else:self.theme_choices[ident]=idx
                self.conn.configure(text='已连接',fg=ACCENT)
                self.status.configure(text=f'{v[0]} {v[1]} 成功，已刷新 {len(self.catalog)} 个核心')
            elif t=='listing':self.show_card(*v)
            elif t=='legacy':
                self.can_list=False
                self.conn.configure(text='仅传输',fg=WARN)
                self.card_info.configure(text=v[0])
                self.status.configure(text='配对通过，可传输游戏或更新固件')
            elif t=='list_error':
                self.conn.configure(text='读取失败',fg=WARN)
                self.card_info.configure(text='目录未刷新，请重试')
                self.status.configure(text=v[0])
            elif t=='connected':
                self.conn.configure(text='配对通过',fg=ACCENT)
                self.status.configure(text='已验证主机，可传输游戏')
            elif t=='state':
                self.jobs[v[0]].state=v[1];self.row(v[0]);self.select(v[0])
            elif t=='progress':
                self.bar['value']=v[0]
                self.status.configure(text=f'{v[1]}    {v[2]}%   '+('正在校验' if v[2]==99 else ''))
            elif t=='sent_fw':
                self.set_busy(False)
                self.pin.delete(0,'end')
                self.conn.configure(text='等待主机确认',fg=WARN)
                self.status.configure(text='主机已校验固件。请在电视上按 A 安装或按 B 取消。')
                messagebox.showinfo('固件已送达','请在主机上按 A 安装并重启，或按 B 取消。\n更新期间保持供电，启动完成后重新进入网口传输页查看版本。')
            elif t=='fw_error':
                self.status.configure(text='请检查主机屏幕和固件版本')
                messagebox.showerror('固件传输失败',v[0])
            elif t=='error':
                self.conn.configure(text='未连接',fg=WARN)
                self.status.configure(text='请检查网线、IP 地址和电视上的配对码')
                messagebox.showerror('无法配对',v[0]+'\n请在主机选择页按 B，并确认电脑与主机在同一局域网。')
            elif t=='summary':
                self.status.configure(text='请在主机上按 B 退出接收并刷新游戏库')
                if v[0]:messagebox.showwarning('部分游戏未传输','\n'.join(v[0][:8])+'\n可修改后重试，已完成的项目会跳过。')
                else:messagebox.showinfo('传输完成','游戏和封面均已校验。请在主机上按 B 返回并刷新游戏库。')
        self.poll_timer=self.after(80,self.poll)

if __name__=='__main__':
    if sys.platform=='win32':ctypes.windll.shcore.SetProcessDpiAwareness(1)
    app=Sender()
    app.mainloop()
