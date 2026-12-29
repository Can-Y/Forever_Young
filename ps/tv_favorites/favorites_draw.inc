/* Same surface, font and artwork loader as the TV shelf. */
#define FAV_GOLD 0xffcf61u
static void fav_star(tv_surface t,int cx,int cy,int radius,unsigned color){
    static const int points[10][2]={{0,-100},{25,-32},{95,-30},{40,14},{59,81},
                                    {0,42},{-59,81},{-40,14},{-95,-30},{-25,-32}};
    for(int y=-radius;y<=radius;y++)for(int x=-radius;x<=radius;x++){
        int inside=0;
        for(int i=0,j=9;i<10;j=i++){
            int ax=points[i][0]*radius,ay=points[i][1]*radius;
            int bx=points[j][0]*radius,by=points[j][1]*radius;
            if((ay>y*100)!=(by>y*100) && x*100<ax+(bx-ax)*(y*100-ay)/(by-ay))inside=!inside;
        }
        if(inside)t.fb[(cy+y)*t.pitch+cx+x]=color;
    }
}
static const char *fav_system(const struct favorite_game *game){
#ifdef AX7020_SEGA_SHARED
    if(!strcmp(game->core,"SMS")){
        int mode=sega_media_mode(game->file);
        if(mode==SEGA_GG)return "GG";
        if(mode==SEGA_SG1000)return "SG-1000";
    }
#endif
    return game->core;
}
static void favorites_draw(tv_surface t){
    unsigned sel=favorites_selected(),n=favorites_size(),first=sel/FAV_PAGE*FAV_PAGE;
    char buf[240],title[192];
    tv_box(t,0,0,1920,1080,0,INK);
    tv_mark(t,85,57);
    tv_label(t,167,52,32,PAPER,"FPGAer Zone",300);
    tv_box(t,442,53,2,42,0,0x3a4050);
    fav_star(t,498,75,21,FAV_GOLD);
    tv_label(t,536,52,32,PAPER,TR("My favorites","我的收藏"),580);
    snprintf(buf,sizeof buf,TR("%u games","%u 款游戏"),n);
    tv_right(t,1836,59,22,SOFT,buf);
    if(!n){
        fav_star(t,960,353,68,FAV_GOLD);
        centered_text(t,960,467,43,PAPER,TR("No favorites yet","暂无收藏"),1640);
        centered_text(t,960,565,32,SOFT,TR("Press LB on a game in your library to add it here",
                                        "在游戏库中选中游戏，按 LB 加入收藏"),1710);
    }else{
        unsigned idx=0,slot=favorites_resolve(sel,&idx);
        const struct favorite_game *g=favorites_get(sel);
        if(slot)shelf_title(title,sizeof title,slot,g->file);
        else snprintf(title,sizeof title,"%s",g->file);
        tv_label(t,86,167,22,FAV_GOLD,fav_system(g),450);
        tv_label(t,84,210,tv_measure(58,title)>1670?43:58,PAPER,title,1750);
        tv_label(t,86,304,22,SOFT,slot?g->file:TR("Game unavailable or scanning","游戏不可用或正在扫描"),1330);
        snprintf(buf,sizeof buf,"%03u   /   %03u",sel+1,n);
        tv_right(t,1836,304,22,PAPER,buf);
        for(unsigned j=0;j<FAV_PAGE && first+j<n;j++){
            unsigned i=first+j,x=86+j*296,y=392;
            int focus=i==sel;
            g=favorites_get(i);
            slot=favorites_resolve(i,&idx);
            if(focus)tv_box(t,x-5,y-5,276,400,20,FAV_GOLD);
            tv_box(t,x,y,266,390,16,focus?0x20242d:0x131925);
            tv_box(t,x+14,y+14,238,266,10,0x0c1019);
            if(slot)shelf_title(title,sizeof title,slot,g->file);
            else snprintf(title,sizeof title,"%s",g->file);
            if(shelf_has_art(FAV_VIEW,j))shelf_draw(t.fb,t.pitch,FAV_VIEW,j,x+23,y+20);
            else{
                if(slot)fav_star(t,x+133,y+135,30,0x5c543f);
                unsigned w=tv_measure(22,fav_system(g));
                tv_label(t,x+133-(w<220?w:220)/2,y+183,22,SOFT,fav_system(g),220);
            }
            tv_label(t,x+19,y+298,22,focus?FAV_GOLD:SOFT,fav_system(g),225);
            tv_label(t,x+19,y+340,22,slot?PAPER:SOFT,title,229);
        }
        tv_box(t,86,832,1748,4,2,0x282e3c);
        unsigned w=1748/((n+FAV_PAGE-1)/FAV_PAGE);
        tv_box(t,86+w*(first/FAV_PAGE),830,w,8,4,FAV_GOLD);
        tv_button(t,84,978,"< >",TR("Select","选择游戏"),0xc1cee6);
        tv_button(t,397,978,TR("Up / Down","上 / 下"),TR("Page","翻页"),0xc1cee6);
        tv_button(t,895,978,"LB",TR("Remove","取消收藏"),FAV_GOLD);
        tv_button(t,1702,978,"A",TR("Play","开始"),MINT);
    }
    tv_right(t,1836,871,22,FAV_GOLD,tv_status());
    tv_box(t,84,934,1752,2,0,0x272c37);
    tv_button(t,1410,978,"B",TR("Back","返回"),0xff8995);
}
#undef FAV_GOLD
