// Streak rules: a broken streak shows 0, daylight saving nights still count as consecutive days, and a zero-padded day from a progress file is accepted.
// Run: npm run streak (also try TZ=America/New_York npm run streak)
const path=require('path');const {JSDOM,VirtualConsole}=require('jsdom');
const fs=require('fs');const file=process.argv[2]||path.resolve(__dirname,'../index.html');
const SRC='<!doctype html><html><head><meta charset="utf8"></head><body>'+fs.readFileSync(file,'utf8')+'</body></html>';
function boot(nowIso,stored){
  const vc=new VirtualConsole();
  const dom=new JSDOM(SRC,{runScripts:'dangerously',virtualConsole:vc,url:'https://example.test/',pretendToBeVisual:true,beforeParse(w){
    w.matchMedia=()=>({matches:false,addEventListener(){}});
    const fixed=new Date(nowIso).getTime();const RD=w.Date;
    class D extends RD{constructor(...a){a.length?super(...a):super(fixed)} static now(){return fixed}}
    w.Date=D;
    if(stored)w.localStorage.setItem('afs-progress-v1',JSON.stringify(stored));}});
  return dom.window;
}
function finishLesson(w,id){const d=w.document;w.location.hash='#'+id;w.dispatchEvent(new w.HashChangeEvent('hashchange'));
  d.querySelectorAll('.q').forEach(q=>[...q.querySelectorAll('.opt')].forEach(o=>{if(!o.disabled)o.dispatchEvent(new w.MouseEvent('click',{bubbles:true}))}));}
const streak=w=>w.document.querySelector('#st-streak').textContent;
let fails=0;const check=(name,got,want)=>{const ok=String(got)===String(want);if(!ok)fails++;console.log((ok?'PASS':'FAIL')+' '+name+': got '+got+', expected '+want)};
// A. Stale streak: last study day a month ago, header still claims a 7-day streak.
let w=boot('2026-12-06T12:00:00',{xp:70,done:{},streak:7,last:'2026-11-1'});
check('A stale streak shown on load',streak(w),0);
// B. DST: day after US spring-forward (Mar 8 2026), studied yesterday, finish a lesson at 00:30.
w=boot('2026-03-09T00:30:00',{xp:30,done:{},streak:3,last:'2026-3-8'});
finishLesson(w,'gradient-descent');check('B streak after DST night (TZ='+process.env.TZ+')',streak(w),4);
// C. Zero-padded lastStudyDay in an imported/edited progress file breaks the streak.
w=boot('2026-12-06T12:00:00',{xp:30,done:{},streak:3,last:'2026-12-05'});
finishLesson(w,'gradient-descent');check('C streak with zero-padded last day',streak(w),4);
process.exitCode=fails?1:0;
