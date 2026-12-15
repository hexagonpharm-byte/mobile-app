import React from 'react';
export function Input({label,placeholder,value,defaultValue,onChange,type='text',hint,error,disabled=false,dir,style}){
  const [f,setF]=React.useState(false);
  const bd=error?'var(--danger)':f?'var(--brand-amber)':'var(--border-strong)';
  return <label dir={dir} style={{display:'grid',gap:6,fontFamily:'var(--font-body)',...style}}>
    {label&&<span style={{fontSize:13,fontWeight:600,color:'var(--text-primary)'}}>{label}</span>}
    <input type={type} placeholder={placeholder} value={value} defaultValue={defaultValue} onChange={onChange} disabled={disabled}
      onFocus={()=>setF(true)} onBlur={()=>setF(false)}
      style={{height:44,padding:'0 14px',borderRadius:'var(--radius-control)',border:'1px solid '+bd,background:disabled?'var(--surface-sunken)':'var(--surface-white)',
      color:'var(--text-primary)',fontSize:15,fontFamily:'inherit',outline:'none',boxShadow:f&&!error?'var(--focus-ring)':'none',transition:'box-shadow var(--dur-fast),border-color var(--dur-fast)'}}/>
    {(error||hint)&&<span style={{fontSize:12,color:error?'var(--danger)':'var(--text-secondary)'}}>{error||hint}</span>}
  </label>;
}