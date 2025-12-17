# Lab1Var6 - Database System

Information system for department students using Haskell classes/instances with MySQL.

## How to Run

1. Setup database:
   ```bash
   mysql -u root -p < schema.sql
   ```

2. Build and run:
   ```bash
   cabal build
   cabal run
   ```

**Note:** Edit `Database.hs` if MySQL credentials differ from default (root/password).
