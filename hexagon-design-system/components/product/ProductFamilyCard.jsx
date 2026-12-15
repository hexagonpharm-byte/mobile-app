import React from 'react';
const ACC={nanobee:['var(--family-nanobee)','var(--family-nanobee-soft)'],bacillus:['var(--family-bacillus)','var(--family-bacillus-soft)'],nanochest:['var(--family-nanochest)','var(--family-nanochest-soft)'],nanovita:['var(--vita-pinacolada)','#DDF3F3'],gutis:['var(--family-gutis)','var(--family-gutis-soft)'],jaguar:['var(--family-jaguar)','var(--jaguar-black)']};
export function ProductFamilyCard({family='nanobee',name,description,count,image,href,onClick}){
  const [a,soft]=ACC[family]||ACC.nanobee;const [h,setH]=React.useState(false);const dk=family==='jaguar';
  return <a href={href} onClick={onClick} onMouseEnter={()=>setH(true)} onMouseLeave={()=>setH(false)}
    style={{display:'grid',gridTemplateColumns:'1fr auto',gap:16,alignItems:'end',minHeight:200,padding:24,borderRadius:'var(--radius-card)',background:soft,textDecoration:'none',color:'inherit',cursor:'pointer',position:'relative',overflow:'hidden',
    boxShadow:h?'var(--shadow-2)':'none',transition:'box-shadow var(--dur-base) var(--ease-out)'}}>
    <div style={{display:'grid',gap:8,alignSelf:'stretch',alignContent:'space-between'}}>
      <span style={{width:28,height:24,clipPath:'var(--hex-clip)',background:a}}/>
      <div style={{display:'grid',gap:6}}>
        <h3 style={{fontFamily:'var(--font-heading)',fontWeight:800,fontSize:26,margin:0,color:dk?'var(--family-jaguar)':'var(--text-heading)'}}>{name}</h3>
        {description&&<p style={{fontSize:14,lineHeight:1.5,margin:0,maxWidth:280,color:dk?'var(--neutral-200)':'var(--text-body)'}}>{description}</p>}
        <span style={{fontSize:13,fontWeight:600,color:dk?'var(--neutral-25)':'var(--text-primary)'}}>{count!=null?count+' products · ':''}Explore {h?'→':'›'}</span>
      </div>
    </div>
    {image&&<img src={image} alt="" style={{height:150,objectFit:'contain',transform:h?'translateY(-4px)':'none',transition:'transform var(--dur-slow) var(--ease-out)'}}/>}
  </a>;
}