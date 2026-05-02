export function LogoMark({ className = 'h-8 w-8' }: { className?: string }) {
  return (
    <svg
      viewBox="0 0 1024 1024"
      aria-hidden="true"
      className={className}
      xmlns="http://www.w3.org/2000/svg"
      fill="none"
    >
      <rect width="1024" height="1024" rx="307" fill="#0b0f0d" />
      <rect x="205" y="205" width="614" height="614" rx="179" stroke="#34d399" strokeWidth="52" />
      <path d="M333 563h179l-77 154 256-256H512l77-154-256 256Z" fill="#34d399" />
    </svg>
  );
}
