import React from 'react';
export function FAQ({items=[],defaultOpen=0}){
  const [o,setO]=React.useState(defaultOpen);
  return <div style={{borderTop:'1px solid var(--border-subtle)'}}>
    {items.map((it,i)=>{const open=o===i;return <div key={i} style={{borderBottom:'1px solid var(--border-subtle)'}}>
      <button onClick={()=>setO(open?-1:i)} style={{width:'100%',display:'flex',justifyContent:'space-between',alignItems:'center',gap:16,padding:'20px 0',background:'none',border:0,cursor:'pointer',textAlign:'start',
        fontFamily:'var(--font-heading)',fontWeight:700,fontSize:17,color:'var(--text-heading)'}}>
        <span>{it.q}</span>
        <span style={{flexShrink:0,width:28,height:24,clipPath:'var(--hex-clip)',background:open?'var(--brand-amber)':'var(--surface-sunken)',display:'grid',placeItems:'center',fontFamily:'var(--font-body)',fontSize:16,color:'var(--text-primary)',transition:'background var(--dur-base)'}}>{open?'−':'+'}</span>
      </button>
      <div style={{display:'grid',gridTemplateRows:open?'1fr':'0fr',transition:'grid-template-rows var(--dur-slow) var(--ease-out)'}}>
        <div style={{overflow:'hidden'}}><p style={{margin:0,padding:'0 48px 20px 0',fontSize:15,lineHeight:1.6,color:'var(--text-body)'}}>{it.a}</p></div>
      </div>
    </div>})}
  </div>;
}