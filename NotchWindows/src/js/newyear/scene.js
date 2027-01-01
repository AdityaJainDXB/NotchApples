// The New Year scene, shared by the Mac app, the Windows app and the clip (docs/NEW_YEAR.md). WebGL2, no libraries, nothing loaded.
// Liquid gold drips out of the notch, turns into 3, 2, 1, bursts at midnight and gathers into the new year, then goes back into the notch.
// Every frame depends only on the time given to render(t), so the clip renders frame by frame and the app plays live from the same code.
(function (root) {
  'use strict';
  var BOOM = 5.4, LENGTH = 15, COUNT = 36864;

  var clamp = function (x, a, b) { return Math.min(b, Math.max(a, x)); };
  var smooth = function (a, b, x) { x = clamp((x - a) / (b - a), 0, 1); return x * x * (3 - 2 * x); };
  function rng(seed) { var s = seed >>> 0; return function () { s = (s + 0x6D2B79F5) | 0; var t = Math.imul(s ^ (s >>> 15), 1 | s); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; }; }

  // ---- Shaders -------------------------------------------------------------------------------------------------------------
  var HEAD = '#version 300 es\nprecision highp float;precision highp int;\n';
  var NOISE = [
    'float h1(float n){return fract(sin(n*127.1)*43758.5453);}',
    'float h2(vec2 p){p=fract(p*vec2(123.34,456.21));p+=dot(p,p+45.32);return fract(p.x*p.y);}',
    'float n2(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*f*(f*(f*6.-15.)+10.);return mix(mix(h2(i),h2(i+vec2(1,0)),f.x),mix(h2(i+vec2(0,1)),h2(i+vec2(1,1)),f.x),f.y);}',
    'float fbm(vec2 p){float v=0.,a=.5;for(int i=0;i<5;i++){v+=a*n2(p);p=mat2(.8,-.6,.6,.8)*p*2.03+11.7;a*=.5;}return v;}',
    'float n3(vec3 p){return mix(n2(p.xy+floor(p.z)*17.3),n2(p.xy+(floor(p.z)+1.)*17.3),smoothstep(0.,1.,fract(p.z)));}',
    'mat2 rot(float a){float c=cos(a),s=sin(a);return mat2(c,-s,s,c);}', ''].join('\n');

  var FULL = HEAD + 'out vec2 uv;void main(){vec2 p=vec2((gl_VertexID<<1)&2,gl_VertexID&2);uv=p;gl_Position=vec4(p*2.-1.,0,1);}';

  // The night: stars, a slow aurora, smoke lit by the fireworks, and a skyline. In the app only a soft dark veil.
  var BG = HEAD + NOISE + [
    'in vec2 uv;out vec4 o;uniform float T,asp,clip,veil;uniform vec3 flash;uniform vec2 flashAt;',
    'float bld(float x,float s,float top,out float id){float c=floor(x*s);id=c;float h=h1(c+s*3.);float e=fract(x*s);float w=.06+.1*h1(c+9.);return (e>w&&e<1.-w*.4)?top*(.25+.75*h*h):0.;}',
    'void main(){vec2 p=(uv*2.-1.)*vec2(asp,1.);',
    ' if(clip<.5){float v=veil*(.62+.2*smoothstep(1.6,.2,length(p)));o=vec4(vec3(.012,.01,.03)*v+flash*.05*v,v);return;}',
    ' float y=p.y+.56;',                                                                      // the waterline
    ' vec3 c=mix(vec3(.050,.022,.085),vec3(.006,.008,.028),smoothstep(-.1,1.25,y));',
    ' c+=vec3(.16,.05,.10)*exp(-max(y,0.)*3.6);',
    ' vec2 g=p*46.;vec2 gi=floor(g);float s=h2(gi+3.1);vec2 off=vec2(h2(gi+1.7),h2(gi+8.3))*.7+.15;',
    ' float tw=.55+.45*sin(T*(1.5+4.*h2(gi+5.))+s*60.);',
    ' c+=step(.93,s)*smoothstep(.13,.0,length(fract(g)-off))*tw*mix(vec3(1.,.8,.6),vec3(.65,.8,1.),h2(gi+2.))*1.1*smoothstep(.1,.6,y);',
    ' float a=fbm(vec2(p.x*.9+T*.05+3.,y*.7-T*.03));float band=fbm(vec2(p.x*2.2-a*2.6+T*.08,y*.35+T*.02));',
    ' c+=(mix(vec3(.10,.55,.50),vec3(.50,.16,.75),smoothstep(.2,1.2,y+a*.4)))*pow(smoothstep(.34,.80,band),1.4)*.34*smoothstep(.05,.5,y)*smoothstep(1.7,.7,y);',
    ' float sm=fbm(p*1.7+vec2(T*.06,-T*.04)+a);c+=flash*(.035+.30*sm*sm*exp(-dot(p-flashAt,p-flashAt)*1.1));',
    // Three rows of buildings, far to near, with lit windows, and one tall spire.
    ' for(int k=0;k<3;k++){float fk=float(k);float id;float x=p.x+fk*3.7+T*.006*(fk+1.);float top=(.42-.09*fk)*(.55+.45*n2(vec2(x*1.1,fk)));float h=bld(x,5.5+3.*fk,top,id);',
    '  if(k==0){float sx=abs(p.x-.98);float ty=y/1.02;float w=.062*(1.-ty)*(1.-.35*step(.45,ty))*(1.-.45*step(.72,ty))+.0035;if(ty<1.&&ty>0.&&sx<w){h=2.;id=77.;x=p.x*1.7;}}',
    '  if(y>0.&&y<h){vec3 b=mix(vec3(.030,.020,.055),vec3(.006,.006,.016),fk*.5)+flash*.018*(1.-fk*.3);',
    '   vec2 wg=vec2(x*(95.+20.*fk),y*(88.+10.*fk));vec2 wi=floor(wg),wf=fract(wg);float on=step(.80+.05*fk,h2(wi+id*7.));',
    '   on*=smoothstep(.18,.3,wf.x)*smoothstep(.82,.7,wf.x)*smoothstep(.2,.32,wf.y)*smoothstep(.8,.68,wf.y);',
    '   b+=on*mix(vec3(1.,.62,.25),vec3(.55,.75,1.),step(.82,h2(wi+id)))*(.45+.9*h2(wi+4.))*(.75+.25*sin(T*2.*h2(wi)+wi.x));c=b;}}',
    ' c+=vec3(1.,.15,.1)*smoothstep(.012,0.,length(p-vec2(.98,.465)))*(.6+.6*sin(T*4.));',
    ' o=vec4(c*veil,1.);}'].join('\n');

  // Liquid gold: drip, countdown and year, as one ray-marched body. Letters come from distance-field textures and are extruded in 3D.
  var METAL = HEAD + NOISE + [
    'in vec2 uv;out vec4 o;uniform float T,asp,scale,morph,shape,burn,wob,orbR,dropY,neck,notchY,exposure,lift,slab;uniform vec2 turn;uniform vec3 flash;uniform vec2 flashAt;',
    'uniform sampler2D ga,gb;uniform vec2 ext;',
    'const float F=3.4;',
    'float glyph(sampler2D s,vec3 p,float dep){vec2 q=p.xy/ext;vec2 cq=clamp(q,-.985,.985);float d=texture(s,cq*vec2(.5,-.5)+.5).r+length((q-cq)*ext);',
    ' vec2 w=vec2(d+.052,abs(p.z)-dep+.052);return min(max(w.x,w.y),0.)+length(max(w,0.))-.052;}',
    'float smin(float a,float b,float k){float h=max(k-abs(a-b),0.)/k;return min(a,b)-h*h*k*.25;}',
    'float map(vec3 p){',
    ' if(shape<.5){float q=clamp((notchY-p.y)/max(notchY-dropY,.001),0.,1.);vec3 dp=p-vec3(0,dropY,0);dp.y*=mix(1.,.86,wob);float d=length(dp)-orbR;',      // the drip
    '  d+=.010*sin(p.y*22.-T*9.)*wob;float nk=length(p-vec3(0,mix(notchY,dropY,q),0))-neck*(1.+1.1*pow(abs(q*2.-1.),3.));',
    '  float lip=length((p-vec3(0,notchY+.05,0))*vec3(.42,1.,1.))-.085*smoothstep(0.,.03,neck);if(neck>.0015)d=smin(d,smin(nk,lip,.12),.13);return d*.8;}',
    ' vec3 q=(p-vec3(0,lift,0))/scale;q.xz=rot(turn.x)*q.xz;q.yz=rot(turn.y)*q.yz;',
    ' float a=shape<1.5?length(q)-orbR:glyph(ga,q,.14);float b=shape>2.5?length(q)-orbR:glyph(gb,q,.14);float d=mix(a,b,morph);',
    ' d+=wob*.055*(sin(q.x*9.+T*7.)*sin(q.y*8.-T*6.)*sin(q.z*9.+T*5.));return d*scale*.78;}',
    'vec3 nrm(vec3 p){vec2 e=vec2(.0085,0);return normalize(vec3(map(p+e.xyy)-map(p-e.xyy),map(p+e.yxy)-map(p-e.yxy),map(p+e.yyx)-map(p-e.yyx)));}',
    // A made-up studio: a dark room, a warm horizon, two long softboxes and the sky's own flashes.
    'vec3 env(vec3 r){float y=r.y;vec3 c=mix(vec3(.05,.03,.07),vec3(.20,.17,.30),smoothstep(-.6,.9,y));',
    ' c+=vec3(1.5,1.1,.7)*smoothstep(.16,.0,abs(y-.16+.10*sin(r.x*2.+T*.5)))*.7;c+=vec3(.55,.42,.34)*smoothstep(.55,1.,r.z);',
    ' c+=vec3(2.6,2.4,2.2)*smoothstep(.16,.05,abs(r.x*.8+y*.6-.55-.35*sin(T*.45)))*smoothstep(-.2,.5,y);',
    ' c+=vec3(.75,.35,1.1)*smoothstep(.22,.02,abs(r.x*.9-y*.5+.62+.2*sin(T*.37)));',
    ' c+=vec3(.5,.28,.10)*smoothstep(.0,-.9,y);',
    ' vec3 f=normalize(vec3(flashAt,.9));c+=flash*pow(max(dot(r,f),0.),5.)*1.4;return c;}',
    'void main(){vec2 s=(uv*2.-1.)*vec2(asp,1.);vec3 ro=vec3(0,0,F),rd=normalize(vec3(s,-F));float t=F-slab;float d=1.,near=9.;int i=0;',
    ' for(;i<64;i++){d=map(ro+rd*t);near=min(near,d);if(d<.0009||t>F+slab)break;t+=d;}',
    ' float aa=fwidth(s.y)*1.2;float cov=d<max(.0012,aa*.35)?1.:0.;',
    ' vec3 halo=vec3(1.,.55,.16)*exp(-max(near,0.)*26.)*.16*exposure;',
    ' if(cov<.5){o=vec4(halo*(1.-smoothstep(0.,1.,burn)),0.);return;}',
    ' vec3 p=ro+rd*t,n=nrm(p);vec2 fl=vec2(T*.22,-T*.16);float rip=n2(p.xy*2.1+fl)*.75+n2(p.xy*4.7-fl)*.25;float e=.05;vec2 dr=vec2(n2((p.xy+vec2(e,0))*2.1+fl)*.75+n2((p.xy+vec2(e,0))*4.7-fl)*.25,n2((p.xy+vec2(0,e))*2.1+fl)*.75+n2((p.xy+vec2(0,e))*4.7-fl)*.25)-rip;',
    ' n=normalize(n-vec3(dr*2.1,0.));vec3 r=reflect(rd,n);float fr=pow(1.-max(dot(n,-rd),0.),5.);',
    ' vec3 gold=mix(vec3(1.,.60,.17),vec3(1.,.74,.34),rip);vec3 c=env(r)*mix(gold,vec3(1.),fr);',
    ' float ao=clamp(map(p+n*.07)/.055,0.,1.);c*=.35+.65*ao;',
    ' vec3 l=normalize(vec3(.5,.9,.8));c+=vec3(1.7,1.35,.9)*pow(max(dot(r,l),0.),90.)*1.6;',
    ' float sw=fract(T*.23+.15);c+=vec3(1.6,1.3,.9)*smoothstep(.10,0.,abs(p.x*.55+p.y*.3-(sw*4.-2.)))*.55;',
    // The metal appears and goes along a glowing, burning edge.
    ' float m=fbm(p.xy*5.+3.)*.72+.28*(.5+.5*sin(p.x*2.));float cut=burn*1.15-.05;if(m<cut)discard;float ed=smoothstep(.075,0.,m-cut)*step(.001,burn);',
    ' c=mix(c,vec3(5.,2.1,.55),ed);o=vec4(c*exposure,1.);}'].join('\n');

  // Every spark is a small streak from where it was a moment ago to where it is now.
  var STREAK = [
    'uniform float T,asp,px,S;uniform vec2 turn;out vec2 q;out vec3 col;out float len;const float F=3.4;',
    'vec2 proj(vec3 p){return p.xy*F/max(F-p.z,.25);}',
    'void emit(vec3 a,vec3 b,float w){vec2 A=proj(a),B=proj(b);vec2 d=A-B;float L=length(d);vec2 u=L>1e-5?d/L:vec2(1,0);w=max(w*F/max(F-a.z,.25),px*1.1);',
    ' int v=gl_VertexID;float sx=(v==0||v==2)?-1.:1.,sy=v<2?-1.:1.;vec2 c=(A+B)*.5+u*sx*(L*.5+w)+vec2(-u.y,u.x)*sy*w;q=vec2(sx*(L*.5/w+1.),sy);len=L*.5/w;gl_Position=vec4(c/vec2(asp,1.),0,1);}', ''].join('\n');
  var SPARK_F = HEAD + 'in vec2 q;in vec3 col;in float len;out vec4 o;void main(){float d=length(vec2(max(abs(q.x)-len,0.),q.y));float a=exp(-d*d*3.2)-.04;if(a<=0.)discard;o=vec4(col*a,0.);}';

  // The dust: circles the orb, bursts at midnight, gathers into the year, and at the end runs back into the notch.
  var DUST = HEAD + NOISE + STREAK + [
    'uniform sampler2D targets;uniform float notchY,BOOM,fit,lift;',
    'vec3 rnd;float hh;vec3 dir;',
    'vec3 home(float t){ivec2 i=ivec2(gl_InstanceID%256,gl_InstanceID/256);vec2 g=texelFetch(targets,i,0).rg;vec3 p=vec3(g,(rnd.z-.5)*.30);p.yz=rot(-turn.y)*p.yz;p.xz=rot(-turn.x)*p.xz;return p*S+vec3(0,lift,0);}',
    'float ease(float x){x=clamp(x,0.,1.);return x*x*x*(x*(x*6.-15.)+10.);}',
    'vec3 at(float t){float a=t-BOOM;',
    ' if(a<0.){float pull=smoothstep(-.85,-.02,a);float r=mix(.42+.75*rnd.x,.03,pull*pull);float w=t*(.5+1.2*rnd.y)+rnd.z*6.283+pull*5.;vec3 p=vec3(cos(w)*r,(rnd.y-.5)*.9*(1.-pull)+.07*sin(t*2.+hh*20.),sin(w)*r);p.xy=rot(.35)*p.xy;return p*fit+vec3(0,.05,0);}',
    ' float sp=.25+2.5*pow(rnd.x,.6);vec3 b=dir*sp*(1.-exp(-2.6*a))*.86*max(asp/1.78,.6);float w=a*(.9-.28*rnd.x);b.xz=rot(w)*b.xz;b.xy=rot(w*.35)*b.xy;b.y-=.10*a*a;b+=.05*vec3(sin(a*5.+hh*40.),cos(a*4.+hh*31.),0.);b.y+=.05;',
    ' float g=ease((a-.75-.55*rnd.y)/1.05);vec3 h=home(t);vec3 p=mix(b,h,g);p.xy+=vec2(-dir.y,dir.x)*sin(g*3.1416)*.30;p.z+=sin(g*3.1416)*.5*dir.z;',
    ' p+=.012*g*vec3(sin(t*3.+hh*50.),cos(t*2.6+hh*70.),0.);',
    ' float td=12.95+.55*rnd.x+.25*(.5+.5*h.x/1.5);float k=clamp((t-td)/.95,0.,1.);if(k>0.){float e=k*k*(1.6*k-.6*k*k);vec3 n=vec3((rnd.y-.5)*.16,notchY+.02,0.);vec3 f=h+vec3(-dir.y*.34,dir.x*.22+.05,dir.z*.5)*sin(k*3.1416);p=mix(f,n,clamp(e,0.,1.));p.xz+=vec2(cos(k*9.+hh*6.),sin(k*9.+hh*6.))*.13*sin(k*3.1416);}',
    ' return p;}',
    'void main(){float id=float(gl_InstanceID);rnd=vec3(h1(id*.013+1.),h1(id*.017+5.),h1(id*.019+9.));hh=h1(id*.023+3.);float cz=rnd.y*2.-1.,an=rnd.z*6.2832;dir=vec3(sqrt(1.-cz*cz)*vec2(cos(an),sin(an)),cz);',
    ' float a=T-BOOM;float b=0.;float w=.0021+.0034*hh*hh*hh;',
    ' if(a<0.){b=step(hh,.055)*smoothstep(1.9,2.6,T)*.6*(1.+1.2*smoothstep(-.8,0.,a));}',
    ' else{b=(.10+.55*exp(-a*1.5))*smoothstep(0.,.25,a+.05)*(.35+1.5*hh*hh);b=mix(b,.20*(.5+hh),smoothstep(.9,1.8,a));float rest=step(hh,.05)*(.35+.65*pow(.5+.5*sin(T*6.+hh*900.),6.))*1.5;b=mix(b,rest,smoothstep(1.95,2.75,a));',
    '  float k=T-(12.95+.55*rnd.x);b=mix(b,(.16+.5*hh*hh*hh),smoothstep(-.05,.1,k));float td=12.95+.55*rnd.x+.25*(.5+.5*home(T).x/1.5);b*=(1.-smoothstep(.80,.95,T-td))*mix(1.,.30,smoothstep(.45,.9,T-td));}',
    ' if(b<.003){gl_Position=vec4(9.);q=vec2(0);col=vec3(0);len=0.;return;}',
    ' vec3 warm=mix(vec3(1.,.50,.13),vec3(1.,.86,.55),hh);vec3 cool=hh<.34?vec3(1.,.22,.55):hh<.67?vec3(.35,.70,1.):vec3(.70,.35,1.);',
    ' col=mix(warm,cool,step(.72,rnd.z)*(a<0.?.3:1.-smoothstep(1.2,2.2,a)*.75))*b;emit(at(T),at(T-.018),w);}'].join('\n');

  // Fireworks: shells of sparks with air drag, gravity, tails and twinkling, and the rocket that carries each one up.
  var SHELL = HEAD + NOISE + STREAK + [
    'uniform vec4 shell[24];uniform vec4 tint[24];uniform int per,segs;uniform float num[24];',     // shell: x, y, time, size   tint: rgb, kind   num: which shell of the programme
    'void main(){int sh=gl_InstanceID/(per*segs);int k=(gl_InstanceID/segs)%per;int g=gl_InstanceID%segs;vec4 s=shell[sh];vec4 c=tint[sh];float no=num[sh];float id=float(k)+no*977.;float a=T-s.z;float r1=h1(id*.031+2.),r2=h1(id*.037+7.),r3=h1(id*.041+4.);',
    ' gl_Position=vec4(9.);q=vec2(0);col=vec3(0);len=0.;float kind=c.a;float life=(kind>1.5&&kind<2.5?2.6:1.75)*(.75+.4*r3);if(a<-.9||a>life)return;',
    ' vec3 ctr=vec3(s.xy,-.75);',
    ' if(a<0.){if(k>34)return;float u=a+.9;float tt=u-float(k)*.011-float(g)*.0022;if(tt<0.)return;float e=tt/.9;vec3 p=ctr+vec3(.05*sin(tt*9.+no)*(1.-e),-(1.-e)*(1.-e)*(s.y+1.05),0.);p.x+=(r1-.5)*.02*float(k)*.05;',
    '  col=vec3(1.,.62,.28)*1.1*exp(-float(k)*.10);emit(p,p-vec3(0,.012,0),.0032);return;}',
    ' float cz=r1*2.-1.,an=r2*6.2832;vec3 d=vec3(sqrt(1.-cz*cz)*vec2(cos(an),sin(an)),cz);float sp=s.w*(.86+.2*r3);',
    ' if(kind>.5&&kind<1.5){an=float(k)/float(per)*6.2832*(1.+step(.5,r1));d=vec3(cos(an),sin(an)*.42,sin(an)*.9);d.xy=rot(no*1.3)*d.xy;if(r1>.72){d*=.45;}}',                       // a ring with a heart
    ' if(kind>1.5&&kind<2.5)sp*=.95;',
    ' if(kind>2.5){an=floor(r2*14.)/14.*6.2832;float l=.25+.75*r1;d=vec3(cos(an)*l,sin(an)*l,(r3-.5)*.3);}',                                                                            // a palm, fourteen arms
    ' float tail=kind>1.5?.055:.030;float ta=a-float(g)*tail;if(ta<0.)return;float tb=max(ta-tail,0.);float kd=kind>1.5&&kind<2.5?1.9:2.7;float gr=kind>1.5&&kind<2.5?.34:.20;',
    ' vec3 A=ctr+d*sp*(1.-exp(-kd*ta))-vec3(0,gr*ta*ta,0);vec3 B=ctr+d*sp*(1.-exp(-kd*tb))-vec3(0,gr*tb*tb,0);',
    ' float f=a/life;float b=(1.-f)*(1.-f)*pow(1.-float(g)/float(segs),1.6);b*=f>.55?.35+1.3*step(.5,fract(r3*9.+a*(9.+6.*r1))):1.;',
    ' vec3 cc=mix(vec3(1.,.95,.85)*1.6,c.rgb,smoothstep(0.,.16,f));if(kind<.5)cc=mix(cc,c.brg,smoothstep(.45,.8,f)*.8);',
    ' col=cc*b*1.55;emit(A,B,.0030+.0016*r2);}'].join('\n');

  // The handwriting: gold ink that follows a sparkler.
  var INK = HEAD + NOISE + 'in vec2 uv;out vec4 o;uniform sampler2D ink;uniform float T,pen,gone,asp;uniform vec4 box;void main(){vec2 s=(uv*2.-1.)*vec2(asp,1.);vec2 q=(s-box.xy)/box.zw;if(max(abs(q.x),abs(q.y))>1.)discard;vec2 t=q*vec2(.5,-.5)+.5;float a=texture(ink,t).a;float x=q.x+q.y*-.10*box.w/box.z;float on=smoothstep(.012,-.012,x-pen);float hot=exp(-max(pen-x,0.)*9.);float m=fbm(s*9.);float keep=smoothstep(gone*1.2-.1,gone*1.2,m);a*=on*keep;float sh=.5+.5*sin(q.x*7.-T*2.4+q.y*2.);vec3 c=mix(vec3(1.,.66,.26),vec3(1.,.95,.80),sh);c=mix(c,vec3(3.4,2.3,1.2),hot);c+=vec3(3.,1.2,.3)*smoothstep(.25,0.,m-gone*1.2+.1)*step(.001,gone);o=vec4(c*a*1.05,a*.92);}';
  var PEN = HEAD + NOISE + STREAK + 'uniform vec4 path[64];uniform vec2 span;uniform float penOn;void main(){float id=float(gl_InstanceID);float r=h1(id*.029+1.),s=h1(id*.033+6.),u=h1(id*.039+3.);float born=mix(span.x,span.y,r);float a=T-born;gl_Position=vec4(9.);q=vec2(0);col=vec3(0);len=0.;float life=.35+.75*u*u;if(a<0.||a>life)return;float f=r*63.;int i=int(f);vec2 p0=mix(path[i].xy,path[min(i+1,63)].xy,fract(f));float an=s*6.2832;vec3 v=vec3(cos(an),sin(an)+.35,(u-.5))*(.10+.55*u);vec3 A=vec3(p0,0.)+v*(1.-exp(-3.*a))*.6-vec3(0,.55*a*a,0);float b0=max(a-.02,0.);vec3 B=vec3(p0,0.)+v*(1.-exp(-3.*b0))*.6-vec3(0,.55*b0*b0,0);float k=1.-a/life;col=mix(vec3(1.,.55,.18),vec3(1.,.93,.75),k)*k*2.2;emit(A,B,.0022+.0015*s);}';

  var DOWN = HEAD + 'in vec2 uv;out vec4 o;uniform sampler2D s;uniform vec2 tx;uniform float first;vec3 g(vec2 d){vec3 c=min(texture(s,uv+d*tx).rgb,vec3(14.));return first>.5?c*smoothstep(.55,1.5,max(c.r,max(c.g,c.b))+.25):c;}void main(){vec3 c=g(vec2(0))*.25+(g(vec2(-1,-1))+g(vec2(1,-1))+g(vec2(-1,1))+g(vec2(1,1)))*.125+(g(vec2(-2,0))+g(vec2(2,0))+g(vec2(0,-2))+g(vec2(0,2)))*.0625;o=vec4(c,1);}';
  var UP = HEAD + 'in vec2 uv;out vec4 o;uniform sampler2D s;uniform vec2 tx;uniform float gain;void main(){vec3 c=texture(s,uv).rgb*4.;c+=(texture(s,uv+tx*vec2(1,0)).rgb+texture(s,uv-tx*vec2(1,0)).rgb+texture(s,uv+tx*vec2(0,1)).rgb+texture(s,uv-tx*vec2(0,1)).rgb)*2.;c+=texture(s,uv+tx).rgb+texture(s,uv-tx).rgb+texture(s,uv+tx*vec2(1,-1)).rgb+texture(s,uv+tx*vec2(-1,1)).rgb;o=vec4(c/16.*gain,1);}';

  var FINAL = HEAD + NOISE + [
    'in vec2 uv;out vec4 o;uniform sampler2D s,bl;uniform float T,asp,clip,a,glow,fade;uniform vec2 notch;uniform float notchGlow;',
    'float nd(vec2 p){vec2 q=vec2(abs(p.x),p.y-1.);vec2 h=vec2(notch.x,notch.y);float r=min(.030,h.y*.5);vec2 d=vec2(q.x-h.x+r,-q.y-h.y+r);return min(max(d.x,d.y),0.)+length(max(d,0.))-r;}',
    'vec3 scene(vec2 u){return texture(s,u).rgb+texture(bl,u).rgb*glow;}',
    'void main(){vec2 p=(uv*2.-1.)*vec2(asp,1.);vec2 u=uv;float hor=.22;float wet=0.;',
    ' if(clip>.5&&uv.y<hor){float dz=(hor-uv.y)/hor;wet=1.;float z=1./(dz+.05);float w1=n2(vec2(p.x*3.*z*.35,z*2.6+T*1.1))-.5,w2=n2(vec2(p.x*11.*z*.2-T*.4,z*7.+T*1.7))-.5;u.y=hor+(hor-uv.y)*1.55+(w1*.05+w2*.018)*(.25+dz);u.x+=(w1*.012+w2*.010)*(.3+dz);}',
    ' float r=length(p-vec2(0,.05));float ring=0.;if(a>0.&&a<1.3){float R=a*2.5;ring=exp(-pow((r-R)*9.,2.))*exp(-a*2.6);u+=normalize(p+1e-4)/vec2(asp,1.)*ring*-.045;}',
    ' vec2 ca=(uv-.5)*(.0012+.010*exp(-max(a,0.)*3.)*step(0.,a));vec3 c=vec3(scene(u+ca).r,scene(u).g,scene(u-ca).b);float al=texture(s,u).a;',
    ' if(wet>.5){float dz=(hor-uv.y)/hor;c*=mix(.62,.26,dz);c+=vec3(.010,.009,.024);c*=smoothstep(0.,.02,dz)*.5+.5;}',
    ' c+=vec3(1.,.72,.42)*ring*.55;c+=vec3(1.,.86,.66)*(a>=0.?exp(-a*7.)*1.5*exp(-r*r*.9):0.);',
    ' if(clip>.5){c*=mix(1.,smoothstep(2.35,.55,length(p*vec2(.86,1.))),.62);}',
    ' float d=nd(p);c+=vec3(1.,.66,.28)*notchGlow*(exp(-max(d,0.)*34.)*.9+exp(-max(d,0.)*8.)*.16);',
    ' c=max(c,0.);c=(c*(2.51*c+.03))/(c*(2.43*c+.59)+.14);c=pow(clamp(c,0.,1.),vec3(.88));',
    ' float e=fwidth(p.y);float rim=smoothstep(e*2.6,0.,abs(d-e*.6))*notchGlow;c=mix(c,vec3(0),smoothstep(e,-e,d));c+=vec3(1.,.72,.36)*rim*.8;al=max(al,smoothstep(e,-e,d));',
    ' c+=(h2(uv*vec2(1913.,1071.)+fract(T)*71.)-.5)*(clip>.5?.018:0.);c=clamp(c,0.,1.)*fade;al=clip>.5?1.:max(al*fade,max(c.r,max(c.g,c.b)));o=vec4(c,al);}'].join('\n');

  // ---- Letters as distance fields --------------------------------------------------------------------------------------------
  function edt1(f, n, d, v, z) {
    var k = 0; v[0] = 0; z[0] = -1e20; z[1] = 1e20;
    for (var q = 1; q < n; q++) { var s; do { var r = v[k]; s = (f[q] - f[r] + q * q - r * r) / (q - r) / 2; } while (s <= z[k] && --k > -1); k++; v[k] = q; z[k] = s; z[k + 1] = 1e20; }
    for (q = 0, k = 0; q < n; q++) { while (z[k + 1] < q) k++; var m = q - v[k]; d[q] = m * m + f[v[k]]; }
  }
  function edt(g, w, h) {
    var n = Math.max(w, h), f = new Float64Array(n), d = new Float64Array(n), v = new Uint16Array(n), z = new Float64Array(n + 1), x, y;
    for (x = 0; x < w; x++) { for (y = 0; y < h; y++) f[y] = g[y * w + x]; edt1(f, h, d, v, z); for (y = 0; y < h; y++) g[y * w + x] = d[y]; }
    for (y = 0; y < h; y++) { for (x = 0; x < w; x++) f[x] = g[y * w + x]; edt1(f, w, d, v, z); for (x = 0; x < w; x++) g[y * w + x] = d[x]; }
  }
  var GW = 512, GH = 256, EXT = [1.5, 0.75];
  /// Draws `text` and returns its alpha and its signed distance, in scene units (negative inside).
  function glyph(text, height) {
    var c = document.createElement('canvas'); c.width = GW; c.height = GH;
    var g = c.getContext('2d', { willReadFrequently: true }), fs = height * GH;
    g.font = '900 ' + fs + 'px -apple-system, "SF Pro Rounded", "Segoe UI Black", "Arial Black", "Segoe UI", sans-serif'; g.textAlign = 'center'; g.textBaseline = 'alphabetic';
    var m = g.measureText(text), wide = (m.actualBoundingBoxLeft + m.actualBoundingBoxRight), k = Math.min(1, GW * 0.90 / wide);
    g.setTransform(k, 0, 0, k, GW / 2 + (m.actualBoundingBoxLeft - m.actualBoundingBoxRight) / 2 * k, GH / 2 + (m.actualBoundingBoxAscent - m.actualBoundingBoxDescent) / 2 * k);
    g.fillStyle = '#fff'; g.fillText(text, 0, 0);
    var px = g.getImageData(0, 0, GW, GH).data, n = GW * GH, alpha = new Float32Array(n), out = new Float64Array(n), inn = new Float64Array(n), sdf = new Float32Array(n);
    for (var i = 0; i < n; i++) { var a = alpha[i] = px[i * 4 + 3] / 255; out[i] = a >= 1 ? 0 : a <= 0 ? 1e20 : Math.pow(Math.max(0, 0.5 - a), 2); inn[i] = a >= 1 ? 1e20 : a <= 0 ? 0 : Math.pow(Math.max(0, a - 0.5), 2); }
    edt(out, GW, GH); edt(inn, GW, GH);
    for (i = 0; i < n; i++) sdf[i] = clamp((Math.sqrt(out[i]) - Math.sqrt(inn[i])) * 2 * EXT[0] / GW, -2, 2);
    // The distance steps from pixel to pixel; three light blurs make the bevels smooth.
    for (var pass = 0, tmp = new Float32Array(n); pass < 3; pass++) {
      for (var y = 0; y < GH; y++) for (var x = 0; x < GW; x++) { var q = y * GW + x; tmp[q] = (sdf[y * GW + Math.max(0, x - 1)] + 2 * sdf[q] + sdf[y * GW + Math.min(GW - 1, x + 1)]) / 4; }
      for (y = 0; y < GH; y++) for (x = 0; x < GW; x++) { q = y * GW + x; sdf[q] = (tmp[Math.max(0, y - 1) * GW + x] + 2 * tmp[q] + tmp[Math.min(GH - 1, y + 1) * GW + x]) / 4; }
    }
    return { alpha: alpha, sdf: sdf };
  }

  // ---- The scene -----------------------------------------------------------------------------------------------------------
  /// opts: year, name, mode 'clip' (its own night sky) or 'overlay' (see-through, over the desktop), notchWidth and notchHeight in
  /// canvas pixels, quality 0...1. Returns { render(t), length, boom } or null when WebGL2 is not there.
  function create(canvas, opts) {
    opts = opts || {};
    var clip = opts.mode === 'clip', W = canvas.width, H = canvas.height, asp = W / H;
    var gl = canvas.getContext('webgl2', { alpha: !clip, premultipliedAlpha: true, antialias: false, depth: false, powerPreference: 'high-performance', preserveDrawingBuffer: !!opts.keep });
    if (!gl) return null;
    var hdr = !!(gl.getExtension('EXT_color_buffer_float') || gl.getExtension('EXT_color_buffer_half_float'));
    var failed = null;
    function program(vs, fs) {
      var p = gl.createProgram();
      [[gl.VERTEX_SHADER, vs], [gl.FRAGMENT_SHADER, fs]].forEach(function (x) { var s = gl.createShader(x[0]); gl.shaderSource(s, x[1]); gl.compileShader(s); if (!gl.getShaderParameter(s, gl.COMPILE_STATUS) && !gl.isContextLost()) failed = failed || gl.getShaderInfoLog(s); gl.attachShader(p, s); });
      gl.linkProgram(p); if (!gl.getProgramParameter(p, gl.LINK_STATUS) && !gl.isContextLost()) failed = failed || gl.getProgramInfoLog(p);
      var loc = {}; return { use: function () { gl.useProgram(p); return this; }, at: function (n) { return n in loc ? loc[n] : (loc[n] = gl.getUniformLocation(p, n)); },
        set: function (o) { for (var k in o) { var v = o[k], l = this.at(k); if (typeof v === 'number') gl.uniform1f(l, v); else gl['uniform' + v.length + 'fv'](l, v); } return this; },
        int: function (o) { for (var k in o) gl.uniform1i(this.at(k), o[k]); return this; } };
    }
    var P = { bg: program(FULL, BG), metal: program(FULL, METAL), dust: program(DUST, SPARK_F), shell: program(SHELL, SPARK_F), ink: program(FULL, INK), pen: program(PEN, SPARK_F), down: program(FULL, DOWN), up: program(FULL, UP), final: program(FULL, FINAL) };
    if (failed) { if (root.console) console.error('New Year scene: ' + failed); return null; }
    gl.bindVertexArray(gl.createVertexArray());

    function texture(w, h, internal, format, type, data, filter) {
      var t = gl.createTexture(); gl.bindTexture(gl.TEXTURE_2D, t); gl.texImage2D(gl.TEXTURE_2D, 0, internal, w, h, 0, format, type, data);
      [[gl.TEXTURE_MIN_FILTER, filter], [gl.TEXTURE_MAG_FILTER, filter], [gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE], [gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE]].forEach(function (x) { gl.texParameteri(gl.TEXTURE_2D, x[0], x[1]); });
      return t;
    }
    function target(w, h) {
      var t = texture(w, h, hdr ? gl.RGBA16F : gl.RGBA8, gl.RGBA, hdr ? gl.HALF_FLOAT : gl.UNSIGNED_BYTE, null, gl.LINEAR), f = gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, f); gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, t, 0); return { t: t, f: f, w: w, h: h };
    }
    var main = target(W, H), mips = [], mw = W, mh = H;
    for (var i = 0; i < 7 && Math.min(mw, mh) > 12; i++) { mw = Math.max(2, mw >> 1); mh = Math.max(2, mh >> 1); mips.push(target(mw, mh)); }

    var year = String(opts.year || new Date().getFullYear()), rand = rng(2027);
    var three = glyph('3', 1.15), two = glyph('2', 1.15), one = glyph('1', 1.15), yr = glyph(year, 0.84);
    var tex = [three, two, one, yr].map(function (g) { return texture(GW, GH, gl.R16F, gl.RED, gl.FLOAT, g.sdf, gl.LINEAR); });
    // Where each grain of dust belongs in the year: points spread over the digits, more of them near the edges.
    var spots = new Float32Array(COUNT * 2), n = 0, guard = 0;
    while (n < COUNT && guard++ < 4e6) { var x = rand() * GW, y = rand() * GH, j = (y | 0) * GW + (x | 0); if (yr.alpha[j] > 0.5 && (yr.sdf[j] > -0.03 || rand() < 0.35)) { spots[n * 2] = (x / GW * 2 - 1) * EXT[0]; spots[n * 2 + 1] = (1 - y / GH * 2) * EXT[1]; n++; } }
    var spotTex = texture(256, COUNT / 256, gl.RG32F, gl.RG, gl.FLOAT, spots, gl.NEAREST);

    var fit = Math.min(1, asp / 1.6), S = 1.0 * fit, name = String(opts.name || '').trim().slice(0, 24);
    // The handwriting, and the line the sparkler follows across it.
    function handwriting() {
      var c = document.createElement('canvas'), cw = c.width = 2048, ch = c.height = name ? 560 : 400, g = c.getContext('2d', { willReadFrequently: true });
      function line(text, y, size, max, font) { g.font = font.replace('$', size); var w = g.measureText(text).width; if (w > max) g.font = font.replace('$', size * max / w); g.fillText(text, cw / 2, y); }
      g.textAlign = 'center'; g.textBaseline = 'middle'; g.fillStyle = '#fff'; g.strokeStyle = '#fff';
      line('Happy New Year', 195, 268, cw * 0.90, 'bold $px "Snell Roundhand", "Segoe Script", "Gabriola", "Apple Chancery", cursive');
      var first = g.getImageData(0, 0, cw, 380).data;
      if (name) line(name, 465, 104, cw * 0.7, '600 $px -apple-system, "SF Pro Rounded", "Segoe UI", sans-serif');
      var t = gl.createTexture(); gl.bindTexture(gl.TEXTURE_2D, t); gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, c); gl.generateMipmap(gl.TEXTURE_2D);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR); gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE); gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      var bw = 1.06 * fit, bh = bw * ch / cw, top = -0.16, box = [0, top * fit - bh, bw, bh], path = new Float32Array(256), prev = 0.3;
      for (var i = 0; i < 64; i++) {
        var X = Math.round((0.03 + 0.94 * i / 63) * cw), sum = 0, cnt = 0;
        for (var y = 0; y < 380; y += 3) for (var dx = -12; dx <= 12; dx += 6) if (first[((y * cw) + clamp(X + dx, 0, cw - 1)) * 4 + 3] > 100) { sum += y + (i % 2 ? 26 : -26); cnt++; }
        var v = cnt ? sum / cnt / ch : prev; prev = v = prev * 0.45 + v * 0.55;
        path[i * 4] = box[0] + (X / cw * 2 - 1) * bw; path[i * 4 + 1] = box[1] + (1 - v * 2) * bh;
      }
      return { t: t, box: box, path: path };
    }
    var ink = handwriting();

    // The fireworks' programme: same every time.
    var COLORS = [[1, 0.28, 0.42], [0.35, 0.72, 1], [1, 0.72, 0.26], [0.72, 0.38, 1], [0.32, 1, 0.66], [1, 0.45, 0.85]];
    var plan = [[-1.18, 0.52, 6.05, 0.62, 0, 0], [1.15, 0.62, 6.35, 0.66, 1, 3], [-0.55, 0.78, 7.05, 0.5, 1, 5], [1.35, 0.25, 7.45, 0.5, 4, 0], [0.35, 0.80, 7.95, 0.62, 2, 2], [-1.38, 0.70, 8.3, 0.6, 3, 1],
      [1.05, 0.74, 8.75, 0.64, 0, 3], [-0.85, 0.50, 9.15, 0.5, 1, 0], [1.45, 0.48, 9.5, 0.52, 5, 1], [-1.25, 0.66, 9.9, 0.68, 2, 2], [0.10, 0.84, 10.3, 0.6, 3, 0], [1.20, 0.66, 10.65, 0.7, 2, 2],
      [-0.70, 0.76, 11.0, 0.56, 4, 1], [-1.42, 0.40, 11.3, 0.52, 0, 0], [0.75, 0.80, 11.5, 0.6, 5, 3], [1.45, 0.58, 11.75, 0.6, 1, 0], [-1.10, 0.70, 11.95, 0.72, 2, 2], [0.0, 0.78, 12.1, 0.74, 3, 0], [1.10, 0.72, 12.2, 0.7, 2, 2], [-0.40, 0.60, 12.35, 0.5, 5, 1]];
    var shells = new Float32Array(96), tints = new Float32Array(96), liveShell = new Float32Array(96), liveTint = new Float32Array(96), num = new Float32Array(24), wide = asp / 1.78;
    plan.forEach(function (p, i) { shells.set([p[0] * wide * 1.15, p[1], p[2], p[3]], i * 4); tints.set(COLORS[p[4]].concat(p[5]), i * 4); });

    var nw = (opts.notchWidth || W * 0.115) / H, nh = 2 * (opts.notchHeight || H * 0.036) / H, notchY = 1 - nh, lift = 0.17 * fit;

    function pass(fb) { gl.bindFramebuffer(gl.FRAMEBUFFER, fb ? fb.f : null); gl.viewport(0, 0, fb ? fb.w : W, fb ? fb.h : H); }
    function bind(unit, t) { gl.activeTexture(gl.TEXTURE0 + unit); gl.bindTexture(gl.TEXTURE_2D, t); }
    var tri = function () { gl.drawArrays(gl.TRIANGLES, 0, 3); }, sparks = function (c) { if (c > 0) gl.drawArraysInstanced(gl.TRIANGLE_STRIP, 0, 4, c); };
    var bounce = function (x) { return x <= 0 ? 0 : Math.exp(-6 * x) * Math.sin(17 * x); };

    /// What the gold is doing at time t.
    function metal(t) {
      var m = { scale: fit, morph: 0, shape: 1, burn: 0, wob: 0, orbR: 0.27, dropY: 0.05, neck: 0, exposure: 1, turn: [0, 0], a: 0, b: 0, box: [0, 0.05, 0.8, 0.8] };
      if (t < 0.55 || (t >= BOOM && t < 6.95) || t > 14.3) return null;
      if (t < 2.25) {                                                                        // the drip swells, stretches, lets go and bounces
        var grow = smooth(0.55, 1.35, t), fall = clamp((t - 1.2) / 0.62, 0, 1), y = notchY - 0.10 * grow - (notchY - 0.15) * fall * fall * fall;
        if (t > 1.82) y = 0.05 - 0.11 * bounce(t - 1.82);
        m.shape = 0; m.orbR = (0.035 + 0.20 * grow + 0.035 * smooth(1.5, 1.9, t)) * fit; m.dropY = y; m.neck = Math.max(0, 0.055 * grow * (1 - smooth(1.2, 1.72, t))); m.wob = Math.exp(-Math.abs(t - 1.85) * 4);
        m.box = null; return m;
      }
      if (t < BOOM) {                                                                        // 3, 2, 1
        var s = [[2.25, 2.6], [3.22, 3.52], [4.22, 4.52], [4.95, 5.2]], k = t < s[1][0] ? 0 : t < s[2][0] ? 1 : t < s[3][0] ? 2 : 3;
        m.morph = smooth(s[k][0], s[k][1], t); m.shape = k === 0 ? 1 : k === 3 ? 3 : 2; m.a = Math.max(0, k - 1); m.b = Math.min(2, k);
        m.wob = Math.sin(Math.PI * m.morph) + 0.06; var beat = t < 2.4 ? 0 : bounce((t - 2.4) % 1);
        m.turn = [0.42 * Math.sin((t - 2.4) * 2.1) + Math.sin(Math.PI * m.morph) * 0.5, 0.10 * Math.sin(t * 1.7)]; m.scale = fit * (1 + 0.10 * beat);
        if (k === 3) { m.orbR = 0.27 - 0.235 * Math.pow(smooth(4.95, BOOM, t), 2); m.exposure = 1 + 7 * Math.pow(smooth(5.05, BOOM, t), 2); m.wob += 0.5 * smooth(5.1, BOOM, t); }
        m.box = [0, 0.05, 1.0 * fit, 0.95 * fit]; return m;
      }
      var show = smooth(6.95, 8.0, t), out = smooth(12.95, 14.15, t);                          // the year
      m.shape = 2; m.a = m.b = 3; m.burn = Math.max(1 - show, out); m.wob = 0.03; m.scale = S; m.exposure = 1 + 0.9 * Math.exp(-Math.max(0, t - 7.9) * 2.2) * show; m.turn = turnAt(t); m.box = [0, lift, 1.62 * S, 0.80 * S]; return m;
    }
    function turnAt(t) { return [0.30 * Math.sin((t - 7.2) * 0.85) * smooth(6.2, 8.4, t) - 0.25 * (1 - smooth(6.0, 8.2, t)), 0.07 * Math.sin(t * 1.1)]; }

    function render(t) {
      var flash = [0, 0, 0], fx = 0, fy = 0.4, fw = 1e-3, a = t - BOOM;
      plan.forEach(function (p, i) { var d = t - p[2]; if (d < 0 || d > 1.6) return; var b = Math.exp(-d * 3.2) * p[3] * 1.5, c = tints; for (var k = 0; k < 3; k++) flash[k] += c[i * 4 + k] * b; fx += shells[i * 4] * b; fy += p[1] * b; fw += b; });
      if (a >= 0) { var bb = 3.2 * Math.exp(-a * 2.4); flash[0] += bb; flash[1] += bb * 0.72; flash[2] += bb * 0.42; fw += bb; }
      var fAt = [fx / (fw + 0.001), fw > 0.01 ? fy / (fw + 1) : 0.4], turn = turnAt(t);
      var veil = clip ? smooth(-0.3, 0.9, t) : smooth(0, 1.2, t) * (1 - smooth(13.6, 14.8, t));

      gl.disable(gl.BLEND); gl.disable(gl.SCISSOR_TEST); pass(main);
      P.bg.use().set({ T: t, asp: asp, clip: clip ? 1 : 0, veil: veil, flash: flash, flashAt: fAt }); tri();

      gl.enable(gl.BLEND); gl.blendFunc(gl.ONE, gl.ONE);
  var live = 0;
      plan.forEach(function (p, i) { var d = t - p[2]; if (d < -0.9 || d > (p[5] === 2 ? 3 : 2.05)) return; for (var k = 0; k < 4; k++) { liveShell[live * 4 + k] = shells[i * 4 + k]; liveTint[live * 4 + k] = tints[i * 4 + k]; } num[live++] = i; });
      if (live) { P.shell.use().set({ T: t, asp: asp, px: 1 / H, S: S, turn: turn }).int({ per: 300, segs: 6 }); gl.uniform4fv(P.shell.at('shell'), liveShell); gl.uniform4fv(P.shell.at('tint'), liveTint); gl.uniform1fv(P.shell.at('num'), num); sparks(live * 1800); }

      var m = metal(t);
      if (m) {
        // Only the part of the picture the gold can touch is ray-marched.
        if (m.box) { var x0 = Math.floor(((m.box[0] - m.box[2] * 1.12) / asp * 0.5 + 0.5) * W), y0 = Math.floor(((m.box[1] - m.box[3] * 1.12) * 0.5 + 0.5) * H); gl.enable(gl.SCISSOR_TEST); gl.scissor(x0, y0, Math.ceil(m.box[2] * 1.12 / asp * W), Math.ceil(m.box[3] * 1.12 * H)); }
        else { gl.enable(gl.SCISSOR_TEST); gl.scissor(Math.floor((0.5 - 0.25 / asp) * W), Math.floor(H * 0.33), Math.ceil(0.5 / asp * W), H); }
        gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA); bind(0, tex[m.a]); bind(1, tex[m.b]);
        var oy = m.shape === 0 ? 0 : m.box[1];
        P.metal.use().set({ T: t, asp: asp, scale: m.scale, morph: m.morph, shape: m.shape, burn: m.burn, wob: m.wob, orbR: m.orbR, dropY: m.dropY, neck: m.neck, notchY: notchY, exposure: m.exposure, turn: m.turn, flash: flash, flashAt: fAt, ext: EXT, lift: oy, slab: m.shape === 0 ? 0.5 : (m.a === 3 ? 0.26 + 1.45 * Math.abs(Math.sin(m.turn[0])) : 0.62) * Math.max(m.scale, 0.3) + 0.06 }).int({ ga: 0, gb: 1 }); tri();
        gl.disable(gl.SCISSOR_TEST);
      }

      gl.blendFunc(gl.ONE, gl.ONE); bind(0, spotTex);
      P.dust.use().set({ T: t, asp: asp, px: 1 / H, S: S, turn: turn, notchY: notchY, BOOM: BOOM, fit: fit, lift: lift }).int({ targets: 0 }); sparks(clip ? COUNT : 26624);

      var penT = [8.35, 10.35], pen = (t - penT[0]) / (penT[1] - penT[0]) * 1.88 - 0.94;
      if (t > penT[0] && t < 14) {
        gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA); bind(0, ink.t); P.ink.use().set({ T: t, pen: t > penT[1] ? 2 : pen, gone: smooth(12.7, 13.7, t), asp: asp, box: ink.box }).int({ ink: 0 }); tri();
        gl.blendFunc(gl.ONE, gl.ONE); P.pen.use().set({ T: t, asp: asp, px: 1 / H, S: S, span: penT, turn: turn }); gl.uniform4fv(P.pen.at('path'), ink.path); sparks(5200);
      }

      gl.disable(gl.BLEND);
      var src = main;
      mips.forEach(function (d, i) { pass(d); bind(0, src.t); P.down.use().set({ tx: [1 / src.w, 1 / src.h], first: i ? 0 : 1 }).int({ s: 0 }); tri(); src = d; });
      gl.enable(gl.BLEND); gl.blendFunc(gl.ONE, gl.ONE);
      for (var i = mips.length - 1; i > 0; i--) { pass(mips[i - 1]); bind(0, mips[i].t); P.up.use().set({ tx: [1 / mips[i].w, 1 / mips[i].h], gain: 0.86 }).int({ s: 0 }); tri(); }
      gl.disable(gl.BLEND); pass(null); bind(0, main.t); bind(1, mips[0].t);
      var charge = smooth(0.1, 0.9, t) * (1 - smooth(1.5, 2.3, t)) + smooth(13.2, 14.1, t) * (1 - smooth(14.35, 15, t)) * 1.5;
      P.final.use().set({ T: t, asp: asp, clip: clip ? 1 : 0, a: a, glow: 0.24, fade: clip ? 1 : smooth(0, 0.3, t) * (1 - smooth(14.5, 14.95, t)), notch: [nw, nh], notchGlow: charge }).int({ s: 0, bl: 1 }); tri();
    }
    return { render: render, length: LENGTH, boom: BOOM, gl: gl };
  }
  root.NewYearScene = { create: create, LENGTH: LENGTH, BOOM: BOOM };
})(typeof window !== 'undefined' ? window : globalThis);
