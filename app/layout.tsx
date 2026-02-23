import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Proposta Comercial — GrowDoc Program Plus",
  description: "Marketing médico completo: tráfego pago + gestão de redes sociais. 8 posts mensais, Reels, Carrosséis e muito mais.",
  icons: {
    icon: "/images/logo.png",
    shortcut: "/images/logo.png",
    apple: "/images/logo.png",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="pt-BR">
      <body className="bg-[#131515] text-white antialiased">
        {children}
      </body>
    </html>
  );
}
