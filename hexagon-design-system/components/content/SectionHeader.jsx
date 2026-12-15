import React from 'react';
export function SectionHeader({eyebrow,title,description,align='left',tone='light',action}){
  const dark=tone==='dark';const c=align==='center';
  return <div style={{display:'flex',alignItems:'flex-end',justifyContent:c?'center':'space-between',gap:24,textAlign:c?'center':'left'}}>
    <div style={{display:'grid',gap:10,justifyItems:c?'center':'start',maxWidth:640}}>
      {eyebrow&&<span style={{display:'inline-flex',alignItems:'center',gap:8,fontSize:12,fontWeight:700,letterSpacing:'.12em',textTransform:'uppercase',color:dark?'var(--brand-amber)':'var(--text-accent)'}}><span style={{width:12,height:10,clipPath:'var(--hex-clip)',background:'var(--brand-amber)'}}/>{eyebrow}</span>}
      <h2 style={{fontFamily:'var(--font-heading)',fontWeight:800,fontSize:36,lineHeight:1.15,letterSpacing:'-.01em',margin:0,color:dark?'var(--neutral-25)':'var(--text-heading)'}}>{title}</h2>
      {description&&<p style={{fontSize:16,lineHeight:1.6,margin:0,color:dark?'var(--neutral-200)':'var(--text-body)'}}>{description}</p>}
    </div>
    {action&&!c&&<div>{action}</div>}
  </div>;
}