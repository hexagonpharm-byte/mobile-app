import React from 'react';
const SIZES={sm:{padding:'8px 14px',fontSize:13,height:36},md:{padding:'12px 20px',fontSize:15,height:44},lg:{padding:'16px 28px',fontSize:16,height:52}};
export function Button({variant='primary',size='md',disabled=false,fullWidth=false,iconLeft,iconRight,href,onClick,children,style}){
  const [h,setH]=React.useState(false);const [p,setP]=React.useState(false);
  const V={
    primary:{bg:'var(--action-primary)',bgH:'var(--action-primary-hover)',fg:'var(--on-action-primary)',bd:'transparent'},
    accent:{bg:'var(--accent)',bgH:'var(--accent-hover)',fg:'var(--on-accent)',bd:'transparent'},
    secondary:{bg:'var(--surface-white)',bgH:'var(--surface-sunken)',fg:'var(--text-primary)',bd:'var(--border-strong)'},
    ghost:{bg:'transparent',bgH:'var(--accent-soft)',fg:'var(--text-primary)',bd:'transparent'},
    inverse:{bg:'var(--neutral-25)',bgH:'var(--neutral-0)',fg:'var(--text-primary)',bd:'transparent'}
  }[variant]||{};
  const s=SIZES[size]||SIZES.md;
  const Tag=href?'a':'button';
  return <Tag href={href} onClick={disabled?undefined:onClick} disabled={Tag==='button'?disabled:undefined}
    onMouseEnter={()=>setH(true)} onMouseLeave={()=>{setH(false);setP(false)}} onMouseDown={()=>setP(true)} onMouseUp={()=>setP(false)}
    style={{display:fullWidth?'flex':'inline-flex',width:fullWidth?'100%':undefined,alignItems:'center',justifyContent:'center',gap:8,boxSizing:'border-box',
    minHeight:s.height,padding:s.padding,fontFamily:'var(--font-body)',fontWeight:600,fontSize:s.fontSize,lineHeight:1,letterSpacing:'.01em',
    borderRadius:'var(--radius-control)',border:'1px solid '+V.bd,background:h&&!disabled?V.bgH:V.bg,color:V.fg,textDecoration:'none',
    cursor:disabled?'not-allowed':'pointer',opacity:disabled?.45:1,transform:p&&!disabled?'scale(.98)':'none',
    transition:'background var(--dur-fast) var(--ease-out),transform var(--dur-fast) var(--ease-out)',...style}}>
    {iconLeft}{children}{iconRight}</Tag>;
}