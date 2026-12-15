import React from 'react';
import { Badge } from '../core/Badge.jsx';
export function ProductCard({image,name,family,form,packSize,price,status,href,onClick,ctaLabel='About product'}){
  const [h,setH]=React.useState(false);
  return <a href={href} onClick={onClick} onMouseEnter={()=>setH(true)} onMouseLeave={()=>setH(false)}
    style={{display:'flex',flexDirection:'column',background:'var(--surface-card)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-card)',overflow:'hidden',textDecoration:'none',color:'inherit',cursor:'pointer',
    boxShadow:h?'var(--shadow-3)':'var(--shadow-1)',transform:h?'translateY(-2px)':'none',transition:'box-shadow var(--dur-base) var(--ease-out),transform var(--dur-base) var(--ease-out)'}}>
    <div style={{aspectRatio:'1/1',background:'var(--surface-warm)',display:'grid',placeItems:'center',position:'relative'}}>
      {image?<img src={image} alt={name} style={{width:'78%',height:'78%',objectFit:'contain'}}/>:<span style={{fontSize:12,color:'var(--text-secondary)'}}>Approved product photo</span>}
      {status&&<Badge tone={status} style={{position:'absolute',top:12,left:12}}/>}
    </div>
    <div style={{padding:'16px 18px 18px',display:'grid',gap:6,flex:1}}>
      {family&&<span style={{fontSize:11,fontWeight:700,letterSpacing:'.12em',textTransform:'uppercase',color:'var(--text-accent)'}}>{family}</span>}
      <h4 style={{fontFamily:'var(--font-heading)',fontSize:17,fontWeight:700,lineHeight:1.3,color:'var(--text-heading)',margin:0}}>{name}</h4>
      {(form||packSize)&&<span style={{fontSize:13,color:'var(--text-secondary)'}}>{[form,packSize].filter(Boolean).join(' · ')}</span>}
      <div style={{display:'flex',justifyContent:'space-between',alignItems:'center',marginTop:'auto',paddingTop:10}}>
        {price?<span style={{fontFamily:'var(--font-heading)',fontWeight:700,fontSize:16,color:'var(--text-primary)'}}>{price}</span>:<span/>}
        <span style={{fontSize:13,fontWeight:600,color:h?'var(--text-primary)':'var(--text-accent)'}}>{ctaLabel} →</span>
      </div>
    </div>
  </a>;
}