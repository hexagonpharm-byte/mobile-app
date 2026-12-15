import React from 'react';
const T={
  available:{bg:'var(--success-soft)',fg:'var(--success)',dot:'var(--success)'},
  'coming-soon':{bg:'var(--amber-100)',fg:'var(--amber-800)',dot:'var(--brand-amber)'},
  discontinued:{bg:'var(--neutral-50)',fg:'var(--neutral-600)',dot:'var(--neutral-400)'},
  neutral:{bg:'var(--neutral-50)',fg:'var(--text-primary)'},
  dark:{bg:'var(--brand-charcoal)',fg:'var(--neutral-25)'},
  nanobee:{bg:'var(--family-nanobee-soft)',fg:'var(--amber-800)'},
  bacillus:{bg:'var(--family-bacillus-soft)',fg:'#11665B'},
  nanochest:{bg:'var(--family-nanochest-soft)',fg:'#4A5F27'},
  gutis:{bg:'var(--family-gutis-soft)',fg:'#145A8F'},
  jaguar:{bg:'var(--jaguar-black)',fg:'var(--family-jaguar)'}
};
const LABEL={available:'Available','coming-soon':'Coming soon',discontinued:'Discontinued'};
export function Badge({tone='neutral',children,style}){
  const t=T[tone]||T.neutral;
  return <span style={{display:'inline-flex',alignItems:'center',gap:6,padding:'4px 10px',borderRadius:'var(--radius-pill)',background:t.bg,color:t.fg,
    fontFamily:'var(--font-body)',fontSize:12,fontWeight:600,lineHeight:1.3,letterSpacing:'.02em',whiteSpace:'nowrap',...style}}>
    {t.dot&&<span style={{width:6,height:6,borderRadius:'50%',background:t.dot}}/>}{children??LABEL[tone]}</span>;
}