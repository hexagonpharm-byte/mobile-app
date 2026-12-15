import React from 'react';
export function BenefitList({items=[],columns=1,tone='light'}){
  const dark=tone==='dark';
  return <ul style={{listStyle:'none',margin:0,padding:0,display:'grid',gridTemplateColumns:'repeat('+columns+',minmax(0,1fr))',gap:'12px 24px'}}>
    {items.map((it,i)=><li key={i} style={{display:'flex',gap:12,alignItems:'flex-start',fontSize:15,lineHeight:1.5,color:dark?'var(--neutral-100)':'var(--text-body)'}}>
      <span style={{flexShrink:0,width:16,height:14,marginTop:4,clipPath:'var(--hex-clip)',background:'var(--brand-amber)'}}/>
      <span>{it}</span></li>)}
  </ul>;
}