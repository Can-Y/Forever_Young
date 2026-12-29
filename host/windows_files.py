"""Windows Explorer file drops and clipboard file lists for a Tk window."""
import ctypes as ct
from ctypes import wintypes as win

shell=ct.WinDLL('shell32',use_last_error=True)
user=ct.WinDLL('user32',use_last_error=True)
controls=ct.WinDLL('comctl32',use_last_error=True)
UINT_PTR=ct.c_size_t
LRESULT=ct.c_ssize_t
PROC=ct.WINFUNCTYPE(LRESULT,win.HWND,win.UINT,win.WPARAM,win.LPARAM,UINT_PTR,UINT_PTR)
WM_DROPFILES=0x0233
WM_NCDESTROY=0x0082
CF_HDROP=15

def api(dll,name,result,*arguments):
    fn=getattr(dll,name)
    fn.argtypes=arguments
    fn.restype=result
    return fn

query=api(shell,'DragQueryFileW',win.UINT,win.HANDLE,win.UINT,win.LPWSTR,win.UINT)
finish=api(shell,'DragFinish',None,win.HANDLE)
accept=api(shell,'DragAcceptFiles',None,win.HWND,win.BOOL)
ancestor=api(user,'GetAncestor',win.HWND,win.HWND,win.UINT)
install=api(controls,'SetWindowSubclass',win.BOOL,win.HWND,PROC,UINT_PTR,UINT_PTR)
remove=api(controls,'RemoveWindowSubclass',win.BOOL,win.HWND,PROC,UINT_PTR)
forward=api(controls,'DefSubclassProc',LRESULT,win.HWND,win.UINT,win.WPARAM,win.LPARAM)
available=api(user,'IsClipboardFormatAvailable',win.BOOL,win.UINT)
open_clip=api(user,'OpenClipboard',win.BOOL,win.HWND)
get_clip=api(user,'GetClipboardData',win.HANDLE,win.UINT)
close_clip=api(user,'CloseClipboard',win.BOOL)

def file_list(handle):
    paths=[]
    for i in range(query(handle,0xffffffff,None,0)):
        length=query(handle,i,None,0)
        buf=ct.create_unicode_buffer(length+1)
        if query(handle,i,buf,length+1):
            paths.append(buf.value)
    return paths

def clipboard_files():
    if not available(CF_HDROP):
        return []
    if not open_clip(None):
        raise ct.WinError(ct.get_last_error())
    try:
        handle=get_clip(CF_HDROP)
        return file_list(handle) if handle else []
    finally:
        close_clip()

def enable_drop(root,callback):
    root.update_idletasks()
    hwnd=ancestor(root.winfo_id(),2)  # GA_ROOT, Tk's outer window
    @PROC
    def dispatch(window,msg,wparam,lparam,ident,data):
        if msg==WM_DROPFILES:
            try:
                paths=file_list(wparam)
                root.after_idle(callback,paths)
            finally:
                finish(wparam)
            return 0
        if msg==WM_NCDESTROY:
            remove(window,dispatch,ident)
        return forward(window,msg,wparam,lparam)
    if not install(hwnd,dispatch,1,0):
        raise ct.WinError(ct.get_last_error())
    root._drop_proc=dispatch  # keep the C callback alive
    accept(hwnd,True)
