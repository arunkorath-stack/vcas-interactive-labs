/* VCAS Interactive Labs — shared engine: navigation + progress, segmented controls,
   steppers, code tracer, quiz and flashcards. Every page loads this, then its own script. */
window.Lab=(()=>{
const $=(s,r=document)=>r.querySelector(s),$$=(s,r=document)=>[...r.querySelectorAll(s)];
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const sleep=ms=>new Promise(r=>setTimeout(r,ms));
const reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;
const store={get(k,d){try{const v=localStorage.getItem(k);return v==null?d:JSON.parse(v)}catch(e){return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch(e){}}};
let key='',prog={};

/* navigation + progress: every <section data-nav="Label" id="..."> becomes a nav link */
function init(k){key='vcasLab.'+k;prog=store.get(key,{});
 const nav=$('#labnav');if(nav){const secs=$$('section[data-nav]');
  nav.innerHTML='<div class="wrap"><a class="home" href="../">← All labs</a>'+secs.map(s=>`<a href="#${s.id}" data-p="${s.id}">${s.hasAttribute('data-nocheck')?'':'<span class="chk"></span>'}${esc(s.dataset.nav)}</a>`).join('')+'<span class="count" id="labcount"></span></div>'}
 paint()}
function done(id){if(prog[id])return;prog[id]=1;store.set(key,prog);paint()}
function paint(){const a=$$('nav.top a[data-p]').filter(x=>x.querySelector('.chk'));let n=0;a.forEach(x=>{const d=!!prog[x.dataset.p];x.classList.toggle('done',d);n+=d});const c=$('#labcount');if(c)c.textContent=`${n} of ${a.length} done`}

/* segmented buttons: seg('#id', ['a','b'], fn, start) or bind existing */
function seg(el,items,fn,start=0){el=typeof el==='string'?$(el):el;
 if(items)el.innerHTML=items.map((t,i)=>`<button type="button" aria-pressed="${i===start}" data-i="${i}">${t}</button>`).join('');
 $$('button',el).forEach(b=>b.addEventListener('click',()=>{$$('button',el).forEach(x=>x.setAttribute('aria-pressed',x===b));fn(+b.dataset.i,b)}));return el}

/* stepper: wires Back / Play / Next / Reset buttons to a render(i) function over n states */
function stepper({n,render,back,next,play,reset,delay=1800,onEnd}){
 let i=0,playing=false,run=0;const N=()=>typeof n==='function'?n():n;
 const go=k=>{i=Math.max(0,Math.min(N()-1,k));render(i);if(back)back.disabled=i===0;if(next)next.disabled=i===N()-1;if(i===N()-1&&onEnd)onEnd()};
 const stop=()=>{playing=false;run++;if(play)play.textContent='▶ Play'};
 if(next)next.onclick=()=>{stop();go(i+1)};if(back)back.onclick=()=>{stop();go(i-1)};if(reset)reset.onclick=()=>{stop();go(0)};
 if(play)play.onclick=async()=>{if(playing){stop();return}playing=true;const id=++run;play.textContent='❚❚ Pause';if(i===N()-1)go(0);while(playing&&id===run&&i<N()-1){await sleep(reduce?300:delay);if(!playing||id!==run)break;go(i+1)}if(id===run)stop()};
 go(0);return{go,get i(){return i},stop}}

/* code tracer: code = array of lines; steps = [{l, v:{}, out:'', note:'', stack:[]}] */
function tracer(root,{code,steps,title='Program',lang=''}){
 root.innerHTML=`<div class="grid2" style="margin-top:0"><div><div class="code" data-c>${code.map((l,i)=>`<div><span class="ln">${i+1}</span>${esc(l)}</div>`).join('')}</div><div class="row" style="margin-top:10px"><button class="btn" data-b>← Back</button><button class="btn primary" data-p>▶ Play</button><button class="btn" data-n>Next →</button><span class="hint" data-s></span></div></div>
 <div><div class="k">Variables / memory</div><div class="vars" data-v></div><div class="k" style="margin-top:12px" data-sth>Call stack</div><div class="vars" data-st></div><div class="k" style="margin-top:12px">Output</div><div class="term"><div class="term-b" data-o style="min-height:70px"></div></div><p data-note style="margin-top:12px"></p></div></div>`;
 const lines=$$('[data-c] div',root);
 return stepper({n:steps.length,back:$('[data-b]',root),next:$('[data-n]',root),play:$('[data-p]',root),delay:1500,render:i=>{const s=steps[i];
  lines.forEach((d,k)=>d.classList.toggle('on',k===s.l));
  const v=s.v||{};$('[data-v]',root).innerHTML=Object.keys(v).length?Object.entries(v).map(([k,x])=>`<span class="var"><b>${esc(k)}</b>${esc(x)}</span>`).join(''):'<span class="hint">none yet</span>';
  const st=s.stack;$('[data-st]',root).innerHTML=st&&st.length?st.map(f=>`<span class="var" style="border-color:var(--c2)">${esc(f)}</span>`).join(' ↑ '):'<span class="hint">main only</span>';
  let o='';for(let k=0;k<=i;k++)if(steps[k].out)o+=steps[k].out;$('[data-o]',root).textContent=o;
  $('[data-note]',root).innerHTML=s.note||'';$('[data-s]',root).textContent=`Step ${i+1} of ${steps.length}`}})}

/* quiz: Q = [[question,[options],correctIndex,explanation],...] */
function quiz(el,Q,{scoreEl,resetEl,doneId}={}){let ans={};
 const draw=()=>{ans={};el.innerHTML=Q.map((q,i)=>`<div class="qz"><div class="qt">${i+1}. ${esc(q[0])}</div><div class="opts">${q[1].map((o,j)=>`<button data-q="${i}" data-o="${j}">${esc(o)}</button>`).join('')}</div><div class="fb" aria-live="polite"></div></div>`).join('');
  $$('.opts button',el).forEach(b=>b.onclick=()=>{const i=+b.dataset.q,j=+b.dataset.o;if(i in ans)return;ans[i]=j;$$('button',b.parentNode).forEach((x,k)=>{x.disabled=true;if(k===Q[i][2])x.classList.add('ok')});if(j!==Q[i][2])b.classList.add('no');b.closest('.qz').querySelector('.fb').innerHTML=(j===Q[i][2]?'<b class="ok">Correct.</b> ':'<b class="no">Not quite.</b> ')+esc(Q[i][3]);sc()});sc()};
 const sc=()=>{const n=Object.keys(ans).length,c=Object.entries(ans).filter(([i,j])=>Q[i][2]===j).length;if(scoreEl)scoreEl.textContent=`Score: ${c} / ${Q.length} · answered ${n}`+(n===Q.length?(c>=Math.ceil(Q.length*.75)?' · Excellent!':' · Review and retry.'):'');if(n===Q.length&&doneId)done(doneId)};
 if(resetEl)resetEl.onclick=draw;draw()}

/* flashcards: FC = [[front,back],...] */
function flash(root,FC){let i=0;
 root.innerHTML='<button class="fc" aria-label="Flashcard, click to flip"><span class="face front"></span><span class="face back"></span></button><div class="fcc"><button class="btn" data-p>← Previous</button><span class="hint" data-n></span><button class="btn" data-f>Flip</button><button class="btn" data-x>Next →</button></div>';
 const fc=$('.fc',root),paint=()=>{const was=fc.classList.contains('flip');fc.classList.remove('flip');$('.front',fc).textContent=FC[i][0];const k=i;setTimeout(()=>{if(k===i)$('.back',fc).textContent=FC[i][1]},was&&!reduce?300:0);$('[data-n]',root).textContent=`Card ${i+1} of ${FC.length}`};
 const f=()=>fc.classList.toggle('flip');fc.onclick=f;$('[data-f]',root).onclick=f;$('[data-x]',root).onclick=()=>{i=(i+1)%FC.length;paint()};$('[data-p]',root).onclick=()=>{i=(i-1+FC.length)%FC.length;paint()};paint()}

/* small helpers */
const rnd=(a,b)=>a+Math.random()*(b-a);
function svgEl(w,h,inner,label=''){return `<svg viewBox="0 0 ${w} ${h}" role="img" aria-label="${esc(label)}">${inner}</svg>`}

return{$,$$,esc,sleep,reduce,store,init,done,seg,stepper,tracer,quiz,flash,rnd,svgEl};
})();
