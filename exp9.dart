// EXPERIMENT 9: Responsive E-Commerce UI using React + Material UI
// Single page app with Navbar, Product Grid, Cart, Snackbar

import { useState } from "react";
import {
  AppBar, Toolbar, Typography, IconButton, Badge, Grid, Card,
  CardMedia, CardContent, CardActions, Button, Drawer, List,
  ListItem, ListItemText, Divider, Box, Chip, Snackbar, Alert,
  Container, TextField, InputAdornment
} from "@mui/material";
import ShoppingCartIcon from "@mui/icons-material/ShoppingCart";
import SearchIcon from "@mui/icons-material/Search";
import DeleteIcon from "@mui/icons-material/Delete";
import StarIcon from "@mui/icons-material/Star";

const PRODUCTS = [
  { id: 1, name: "Wireless Headphones", price: 1999, category: "Electronics", rating: 4.5, image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300&h=200&fit=crop" },
  { id: 2, name: "Running Shoes", price: 2499, category: "Fashion", rating: 4.2, image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=200&fit=crop" },
  { id: 3, name: "Backpack", price: 1299, category: "Fashion", rating: 4.0, image: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=300&h=200&fit=crop" },
  { id: 4, name: "Smart Watch", price: 3999, category: "Electronics", rating: 4.7, image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300&h=200&fit=crop" },
  { id: 5, name: "Coffee Maker", price: 1799, category: "Kitchen", rating: 4.3, image: "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=300&h=200&fit=crop" },
  { id: 6, name: "Sunglasses", price: 899, category: "Fashion", rating: 3.9, image: "https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=300&h=200&fit=crop" },
];

const CATEGORIES = ["All", "Electronics", "Fashion", "Kitchen"];

export default function App() {
  const [cart, setCart] = useState([]);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [search, setSearch] = useState("");
  const [category, setCategory] = useState("All");
  const [snack, setSnack] = useState(false);

  const addToCart = (product) => {
    setCart((prev) => {
      const exists = prev.find((i) => i.id === product.id);
      if (exists) return prev.map((i) => i.id === product.id ? { ...i, qty: i.qty + 1 } : i);
      return [...prev, { ...product, qty: 1 }];
    });
    setSnack(true);
  };

  const removeFromCart = (id) => setCart((prev) => prev.filter((i) => i.id !== id));

  const total = cart.reduce((sum, i) => sum + i.price * i.qty, 0);
  const cartCount = cart.reduce((sum, i) => sum + i.qty, 0);

  const filtered = PRODUCTS.filter((p) =>
    (category === "All" || p.category === category) &&
    p.name.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <Box sx={{ bgcolor: "#f5f5f5", minHeight: "100vh" }}>
      {/* NAVBAR */}
      <AppBar position="sticky" sx={{ bgcolor: "#1a1a2e" }}>
        <Toolbar>
          <Typography variant="h6" sx={{ flexGrow: 1, fontWeight: "bold", letterSpacing: 1 }}>
            🛍️ ShopEasy
          </Typography>
          <IconButton color="inherit" onClick={() => setDrawerOpen(true)}>
            <Badge badgeContent={cartCount} color="error">
              <ShoppingCartIcon />
            </Badge>
          </IconButton>
        </Toolbar>
      </AppBar>

      <Container maxWidth="lg" sx={{ py: 4 }}>
        {/* SEARCH */}
        <TextField
          fullWidth
          placeholder="Search products..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
          sx={{ mb: 3, bgcolor: "white", borderRadius: 2 }}
          InputProps={{
            startAdornment: <InputAdornment position="start"><SearchIcon /></InputAdornment>,
          }}
        />

        {/* CATEGORY FILTER */}
        <Box sx={{ display: "flex", gap: 1, mb: 3, flexWrap: "wrap" }}>
          {CATEGORIES.map((cat) => (
            <Chip
              key={cat}
              label={cat}
              onClick={() => setCategory(cat)}
              color={category === cat ? "primary" : "default"}
              sx={{ fontWeight: category === cat ? "bold" : "normal", bgcolor: category === cat ? "#1a1a2e" : undefined, color: category === cat ? "white" : undefined }}
            />
          ))}
        </Box>

        {/* PRODUCT GRID */}
        <Grid container spacing={3}>
          {filtered.map((product) => (
            <Grid item xs={12} sm={6} md={4} key={product.id}>
              <Card sx={{ borderRadius: 3, boxShadow: 3, height: "100%", display: "flex", flexDirection: "column", transition: "transform 0.2s", "&:hover": { transform: "translateY(-4px)", boxShadow: 6 } }}>
                <CardMedia component="img" height="180" image={product.image} alt={product.name} />
                <CardContent sx={{ flexGrow: 1 }}>
                  <Chip label={product.category} size="small" sx={{ mb: 1, bgcolor: "#e8eaf6", color: "#1a1a2e" }} />
                  <Typography variant="h6" fontWeight="bold">{product.name}</Typography>
                  <Box sx={{ display: "flex", alignItems: "center", gap: 0.5, my: 0.5 }}>
                    <StarIcon sx={{ color: "#f5a623", fontSize: 18 }} />
                    <Typography variant="body2" color="text.secondary">{product.rating}</Typography>
                  </Box>
                  <Typography variant="h6" color="#1a1a2e" fontWeight="bold">₹{product.price.toLocaleString()}</Typography>
                </CardContent>
                <CardActions sx={{ p: 2, pt: 0 }}>
                  <Button fullWidth variant="contained" onClick={() => addToCart(product)}
                    sx={{ bgcolor: "#1a1a2e", borderRadius: 2, "&:hover": { bgcolor: "#16213e" } }}>
                    Add to Cart
                  </Button>
                </CardActions>
              </Card>
            </Grid>
          ))}
        </Grid>
      </Container>

      {/* CART DRAWER */}
      <Drawer anchor="right" open={drawerOpen} onClose={() => setDrawerOpen(false)}>
        <Box sx={{ width: 320, p: 2 }}>
          <Typography variant="h6" fontWeight="bold" gutterBottom>🛒 Your Cart ({cartCount})</Typography>
          <Divider sx={{ mb: 2 }} />
          {cart.length === 0 ? (
            <Typography color="text.secondary" textAlign="center" mt={4}>Cart is empty!</Typography>
          ) : (
            <>
              <List disablePadding>
                {cart.map((item) => (
                  <ListItem key={item.id} disablePadding sx={{ mb: 1 }}
                    secondaryAction={
                      <IconButton edge="end" onClick={() => removeFromCart(item.id)}>
                        <DeleteIcon color="error" />
                      </IconButton>
                    }>
                    <ListItemText
                      primary={item.name}
                      secondary={`₹${item.price.toLocaleString()} × ${item.qty}`}
                    />
                  </ListItem>
                ))}
              </List>
              <Divider sx={{ my: 2 }} />
              <Box sx={{ display: "flex", justifyContent: "space-between", mb: 2 }}>
                <Typography fontWeight="bold">Total</Typography>
                <Typography fontWeight="bold" color="#1a1a2e">₹{total.toLocaleString()}</Typography>
              </Box>
              <Button fullWidth variant="contained" size="large"
                sx={{ bgcolor: "#1a1a2e", borderRadius: 2 }}>
                Checkout
              </Button>
            </>
          )}
        </Box>
      </Drawer>

      {/* SNACKBAR */}
      <Snackbar open={snack} autoHideDuration={2000} onClose={() => setSnack(false)} anchorOrigin={{ vertical: "bottom", horizontal: "center" }}>
        <Alert severity="success" onClose={() => setSnack(false)}>Added to cart! 🛒</Alert>
      </Snackbar>
    </Box>
  );
}