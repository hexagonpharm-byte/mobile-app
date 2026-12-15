import React from 'react';
import { Button } from '../core/Button.jsx';
import { Badge } from '../core/Badge.jsx';
export function ProductHero({eyebrow,title,description,image,status,primaryCta,secondaryCta,onPrimary,onSecondary,tone='light'}){
  const dark=tone==='dark';
  return <section style={{display:'grid',gridTemplateColumns:'minmax(0,1.1fr) minmax(0,1fr)',gap:48,alignItems:'center',padding:'56px 48px',borderRadius:'var(--radius-lg)',
    background:dark?'var(--surface-inverse)':'var(--surface-white)',border:dark?'none':'1px solid var(--border-subtle)'}}>
    <div style={{display:'grid',gap:18,justifyItems:'start'}}>
      {status&&<Badge tone={status}/>}
      {eyebrow&&<span style={{fontSize:12,fontWeight:700,letterSpacing:'.12em',textTransform:'uppercase',color:dark?'var(--brand-amber)':'var(--text-accent)'}}>{eyebrow}</span>}
      <h1 style={{fontFamily:'var(--font-heading)',fontWeight:800,fontSize:44,lineHeight:1.1,letterSpacing:'-.02em',margin:0,color:dark?'var(--neutral-25)':'var(--text-heading)'}}>{title}</h1>
      {description&&<p style={{fontSize:17,lineHeight:1.6,margin:0,color:dark?'var(--neutral-200)':'var(--text-body)',maxWidth:520}}>{description}</p>}
      <div style={{display:'flex',gap:12,flexWrap:'wrap',marginTop:6}}>
        {primaryCta&&<Button variant="accent" size="lg" onClick={onPrimary}>{primaryCta}</Button>}
        {secondaryCta&&<Button variant={dark?'inverse':'secondary'} size="lg" onClick={onSecondary}>{secondaryCta}</Button>}
      </div>
    </div>
    <div style={{display:'grid',placeItems:'center',position:'relative',minHeight:320}}>
      <div style={{position:'absolute',width:'86%',aspectRatio:'1.15/1',clipPath:'var(--hex-clip)',background:dark?'var(--surface-inverse-2)':'var(--amber-100)'}}/>
      {image&&<img src={image} alt="" style={{position:'relative',maxHeight:380,maxWidth:'90%',objectFit:'contain'}}/>}
    </div>
  </section>;
}