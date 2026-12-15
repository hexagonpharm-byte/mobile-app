import React from 'react';
export function IngredientPanel({title='Composition',ingredients=[],note}){
  return <div style={{background:'var(--surface-card)',border:'1px solid var(--border-subtle)',borderRadius:'var(--radius-card)',overflow:'hidden'}}>
    <div style={{padding:'16px 20px',borderBottom:'1px solid var(--border-subtle)',display:'flex',alignItems:'center',gap:10}}>
      <span style={{width:14,height:12,clipPath:'var(--hex-clip)',background:'var(--brand-amber)'}}/>
      <h4 style={{fontFamily:'var(--font-heading)',fontWeight:700,fontSize:17,margin:0,color:'var(--text-heading)'}}>{title}</h4>
    </div>
    {ingredients.map((ing,i)=><div key={i} style={{display:'grid',gridTemplateColumns:'1fr auto',gap:16,padding:'14px 20px',borderTop:i?'1px solid var(--border-subtle)':'none'}}>
      <div style={{display:'grid',gap:2}}><span style={{fontWeight:600,fontSize:15,color:'var(--text-primary)'}}>{ing.name}</span>{ing.role&&<span style={{fontSize:13,color:'var(--text-secondary)'}}>{ing.role}</span>}</div>
      {ing.amount&&<span style={{fontFamily:'var(--font-mono)',fontSize:13,color:'var(--text-primary)',alignSelf:'center'}}>{ing.amount}</span>}
    </div>)}
    {note&&<div style={{padding:'12px 20px',background:'var(--surface-sunken)',fontSize:12,color:'var(--text-secondary)'}}>{note}</div>}
  </div>;
}