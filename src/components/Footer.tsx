
import { Link } from "react-router-dom";

const Footer = () => {
  return (
    <footer className="bg-theater-cream border-t border-border mt-auto">
      <div className="container mx-auto px-4 py-8">
        <div className="flex flex-col md:flex-row justify-between items-center space-y-4 md:space-y-0">
          {/* Logo and name */}
          <div className="flex items-center space-x-2">
            <div className="theater-gradient rounded-lg p-2">
              <span className="text-lg font-bold text-theater-cream">TGB</span>
            </div>
            <span className="font-playfair text-lg font-bold">
              Theater Gruppe Boke
            </span>
          </div>

          {/* Legal links */}
          <div className="flex items-center space-x-6">
            <Link 
              to="/impressum" 
              className="text-muted-foreground hover:text-theater-purple transition-colors"
            >
              Impressum
            </Link>
            <hr/>
            <Link 
              to="/datenschutz" 
              className="text-muted-foreground hover:text-theater-purple transition-colors"
            >
              Datenschutz
            </Link>
          </div>
        </div>

        <hr/>
        
        <div className="text-center text-sm text-muted-foreground">
          <p>&copy; {new Date().getFullYear()} Theater Gruppe Boke. Alle Rechte vorbehalten.</p>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
