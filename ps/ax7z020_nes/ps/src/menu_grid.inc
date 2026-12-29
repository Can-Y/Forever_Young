static void menu_number(char *dst,uint32_t value){char tmp[10];unsigned n=0,i=0;do{tmp[n++]=(char)('0'+value%10);value/=10;}while(value);while(n)dst[i++]=tmp[--n];dst[i]=0;}
API void menu_render(uint32_t *f,uint32_t w,uint32_t h,uint32_t stride){
#ifdef AX7020_TV_MENU
 if(f && w==1920 && h==1080 && stride>=w && stride<=UINT32_MAX/h){
  tv_library((tv_surface){f,stride});
  return;
 }
#endif
 const palette *p=&themes[menu_theme()%3u];uint32_t i,start,index,x,y,s,xx,yy;char label[19],page[24];
 static const char *const titles[]={"FPGAer Zone-NES","FPGAer Zone-GB","FPGAer Zone-GBA","FPGAer Zone-SNES","FPGAer Zone-SMS","FPGAer Zone-NEOGEO"};
 static const char *const short_names[]={"NES","GB","GBA","SNES","SMS","NEOGEO"};
 static const char *const empty_names[]={"NO NES FILES","NO GB FILES","NO GBA FILES","NO SNES FILES","NO SMS FILES","NO NEOGEO FILES"};
 unsigned core=menu_core();if(core<1u || core>6u)core=1u;
 if(!f||!w||!h||stride<w)return;
 rectangle(f,w,h,stride,0,0,w,h,p->background);
 s=w>=1600u&&h>=900u?4u:(w>=1000u?2u:1u);
 text(f,w,h,stride,30,24,s,0xffffff,titles[core-1u]);
 text(f,w,h,stride,w>64u*s+30u?w-64u*s-30u:0,24,s,0xffffff,menu_scale_enabled()?"FULL ON":"FULL OFF");
 if(menu_count() && menu_display_name(menu_selected()))
  text(f,w,h,stride,48,96,w>=1600?2u:1u,0xffffff,menu_display_name(menu_selected()));
 start=(menu_selected()/MENU_PAGE_SIZE)*MENU_PAGE_SIZE;
 for(i=0;i<MENU_PAGE_SIZE;i++){
  index=start+i;if(index>=menu_count())break;
  x=(48u+i%6u*304u)*w/1920u;y=(150u+i/6u*260u)*h/1080u;
  {uint32_t cw=280u*w/1920u,ch=238u*h/1080u,b=w>=1600?4u:2u;
   rectangle(f,w,h,stride,x,y,cw,ch,index==menu_selected()?p->accent:p->header);
   rectangle(f,w,h,stride,x+b,y+b,cw-2*b,ch-2*b,p->header);
   rectangle(f,w,h,stride,x+40u*w/1920u,y+12u*h/1080u,200u*w/1920u,160u*h/1080u,p->background);
   text(f,w,h,stride,x+80u*w/1920u,y+78u*h/1080u,w>=1600?2u:1u,0xffffff,short_names[core-1u]);}
  {const char *name=menu_display_name(index);unsigned n=0;if(!name)continue;
   while(n<17u&&name[n]){label[n]=name[n];n++;}if(name[n]&&n>=3){label[n-3]='.';label[n-2]='.';label[n-1]='.';}label[n]=0;}
  text(f,w,h,stride,x+12u*w/1920u,y+185u*h/1080u,w>=1600?2u:1u,0xffffff,label);
 }
 if(!menu_count())text(f,w,h,stride,48,150,s,0xffffff,empty_names[core-1u]);
 if(w>=1600u&&h>=900u){
  rectangle(f,w,h,stride,0,950,w,130,p->header);
  text(f,w,h,stride,48,970,2,0xffffff,"DIRECTION SELECT  A START  Y/X PAGE");
  text(f,w,h,stride,48,1003,2,0xffffff,"B+LEFT/RIGHT FULL  B BACK  HOME/OK MENU");
  text(f,w,h,stride,48,1036,2,0xffffff,menu_status());
  text(f,w,h,stride,1200,970,2,0xffffff,"PAGE");
  menu_number(page,menu_count()?start/MENU_PAGE_SIZE+1u:0u);
  for(i=0;page[i];i++){}page[i++]='/';
  menu_number(page+i,menu_count()/MENU_PAGE_SIZE+(menu_count()%MENU_PAGE_SIZE!=0u));
  text(f,w,h,stride,1280,970,2,0xffffff,page);
  rectangle(f,w,h,stride,1760,944,129,129,0xffffff);
  for(yy=0;yy<129;yy++)for(xx=0;xx<129;xx++)if(brand_qr[yy*17u+xx/8u]&(0x80u>>(xx%8u)))f[(944u+yy)*stride+1760u+xx]=0;
  if(menu_progress()>=0){rectangle(f,w,h,stride,1200,1020,400,20,0x304050);rectangle(f,w,h,stride,1200,1020,400u*(uint32_t)menu_progress()/100u,20,0x20c080);}
 }
}
