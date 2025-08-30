# Sui Calculator Contract

This project is a Move smart contract for the Sui blockchain, providing basic calculator operations as on-chain functions. It demonstrates how to use Sui primitives for object creation, transfer, and transaction context management.

## Features
- On-chain calculator supporting addition, subtraction, multiplication, and division
- Each operation creates an `Output` object with the result and transfers it to the transaction sender
- Example of using Sui's object and transaction context modules

## Module Overview
- **Output struct**: Stores the result of a calculation and a unique object ID
- **Functions**:
  - `start(ctx: &mut TxContext)`: Initializes an Output object with result 0
  - `add(a: u64, b: u64, ctx: &mut TxContext)`: Adds two numbers
  - `sub(a: u64, b: u64, ctx: &mut TxContext)`: Subtracts two numbers
  - `mul(a: u64, b: u64, ctx: &mut TxContext)`: Multiplies two numbers
  - `div(a: u64, b: u64, ctx: &mut TxContext)`: Divides two numbers

## Usage
1. Clone the repository and install Sui CLI.
2. Build the contract:
   ```bash
   sui move build
   ```
3. Run tests:
   ```bash
   sui move test
   ```
4. Publish and interact with the contract using Sui CLI or a frontend.

## File Structure
- `sources/sui_calculator.move`: Main contract module
- `tests/sui_calculator_tests.move`: Example tests
- `Move.toml`: Project manifest

## License
MIT
