
import { useState } from "react";

interface AccordionProps {
  summary: React.ReactNode;
  children: React.ReactNode;
  defaultOpen?: boolean;
}

export const Accordion = ({ summary, children, defaultOpen = false }: AccordionProps) => {
  const [open, setOpen] = useState(defaultOpen);

  return (
    <div className="border rounded mb-4 bg-white">
      <button
        className={`w-full flex items-center bg-white justify-between px-6 py-4 text-lg font-bold text-left focus:outline-none transition-all duration-300 ${open ? "pb-0" : ""}`}
        onClick={() => setOpen((o) => !o)}
        aria-expanded={open}
      >
        <span
            className={`transition-all duration-400 ${open ? "w-full" : "w-4/7"}`}
            style={{ transitionProperty: "width" }}
        >
            {summary}
        </span>
        <span className={`transition-transform duration-400 ${open ? "rotate-0" : "rotate-90"}`}>
          <svg width="24" height="24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="chevron">
            <polyline points="6 9 12 15 18 9" />
          </svg>
        </span>
      </button>
      {open && (
        <div className="px-6 pb-4 pt-2 animate-fade-in">
          {children}
        </div>
      )}
    </div>
  );
};

// Optional: kleine Fade-in Animation
// In deiner index.css:

