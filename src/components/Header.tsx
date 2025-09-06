
import { useState } from "react";
import { Link, NavLink, useLocation } from "react-router-dom";
// import { Button } from "@/components/ui/button";
import { Sheet, SheetContent, SheetTrigger } from "../components/ui/sheet";
import { Menu } from "lucide-react";

const Header = () => {
  const [isOpen, setIsOpen] = useState(false);
  const location = useLocation();

  const navigation = [
    { name: "Start", href: "/" },
    { name: "Chronik", href: "/chronik" },
    { name: "Gästebuch", href: "/gaestebuch" },
    { name: "Tickets", href: "/tickets" },
    { name: "Kontakt", href: "/kontakt" },
    // { name: "test", href: "/test" },
  ];

  const isActive = (href: string) => location.pathname === href;

  return (
    <header className="sticky bg-white top-0 z-50 w-full border-b border-border/40 bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
      <div className="container mx-auto flex h-16 items-center justify-between px-4">
        {/* Logo */}
        <Link to="/" className="flex items-center space-x-2 text-black">
          <img
            src="/Lippeburgtheater-logo-klein-e1532028049323.jpg"
            alt="Theater Gruppe Boke Logo"
            className=""
          />
          {/* <span className="text-xl text-black/70 font-inter font-bold hidden sm:block">
            Lippeburgtheater
          </span> */}
        </Link>

        <nav className="hidden md:flex space-x-6">
          {navigation.map((item) => (
            <NavLink
              key={item.name}
              to={item.href}
              className={`px-2 py-2 hover:text-orange-300 hover:bg-gray-100 rounded transition-colors ${isActive(item.href) ? "text-orange-400 font-bold" : "text-black"}`}
            >
              {item.name}
            </NavLink>
          ))}
        </nav>

        {/* Mobile Navigation */}
        <Sheet open={isOpen} onOpenChange={setIsOpen}>
          <SheetTrigger asChild className="md:hidden">
            <button>
              <Menu className="h-5 w-5" />
              <span className="sr-only">Toggle navigation menu</span>
            </button>
          </SheetTrigger>
          <SheetContent side="right" className="w-[300px] sm:w-[400px]">
            <nav className="flex flex-col space-y-4 mt-4">
              {navigation.map((item) => (
                <button
                  key={item.name}
                  className={`justify-start ${
                    isActive(item.href)
                      ? "bg-theater-purple text-theater-cream"
                      : "hover:bg-theater-purple/10"
                  } transition-colors`}
                  onClick={() => setIsOpen(false)}
                >
                  <Link to={item.href}>{item.name}</Link>
                </button>
              ))}
            </nav>
          </SheetContent>
        </Sheet>
      </div>
    </header>
  );
};

export default Header;
