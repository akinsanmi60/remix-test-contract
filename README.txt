Solidity Variables & Data Types Reference

VARIABLE TYPES
- State Variables: Stored permanently on blockchain
- Local Variables: Exist only during function execution are not saved to the blockchain.
- Global Variables: Provide blockchain info (msg.sender, block.timestamp)

DATA TYPES

VALUE TYPES (stored by value)

Boolean:
  bool public isActive = true;
  bool public isCompleted = false;

Integers:
  int8, int16, ..., int256   // Signed (-/+) 
  uint8, uint16, ..., uint256 // Unsigned (+ only)
  int = int256, uint = uint256 // Default 256 bits

Address:
  address public user = 0x...;
  address payable public payableAddr = payable(user);
  Members: .balance, .transfer(amount)

Bytes:
  bytes1 to bytes32          // Fixed size
  bytes public dynamicBytes; // Dynamic
  string public text = "Hi"; // UTF-8 string

Enum:
  enum Status {Pending, Approved}
  Status public status = Status.Pending;

REFERENCE TYPES (stored by reference)

Arrays:
  uint[5] public fixedArray;    // Fixed size
  uint[] public dynamicArray;   // Dynamic size
  Operations: .push(), .pop(), .length

Struct:
  struct User {
    uint id;
    string name;
    address wallet;
  }
  User public user = User(1, "Alice", 0x...);

Mapping:
  mapping(address => uint) public balances;
  mapping(uint => string) public data;

SPECIAL TYPES & UNITS

Ether Units:
  1 ether = 10^18 wei
  1 gwei = 10^9 wei

Time Units:
  1 minutes = 60 seconds
  1 hours = 3600 seconds
  1 days = 86400 seconds
  1 weeks = 604800 seconds

Global Variables:
  msg.sender    // Address of caller
  msg.value     // Ether sent
  block.number  // Current block
  block.timestamp // Current time

TYPE CONVERSION

Explicit:
  uint8 a = 100;
  uint16 b = uint16(a);  // Safe widening
  uint8 c = uint8(b);    // Unsafe narrowing

Address:
  address payable payAddr = payable(regularAddr);

MEMORY KEYWORDS
- storage: Permanent (state variables)
- memory: Temporary (function parameters)
- calldata: Read-only (external function parameters)

EXAMPLE:
contract ExampleA {
    uint public count;                    // State variable
    mapping(address => uint) public balances;
    
    function update() public {
        uint temp = 10;                   // Local variable
        count = temp + 1;
        balances[msg.sender] = count;
    }
}

Constants:
- Constants are variables that cannot be modified.
- Their value is hard coded and using constants can save gas cost.

EXAMPLE:
contract ConstantsExample {
    // Constant variables (UPPER_CASE naming convention)
    uint256 public constant MAX_SUPPLY = 1000000;
    address public constant OWNER = 0x742d35Cc6634C0532925a3b8Dc2388e46F6E2F4E;
    string public constant TOKEN_NAME = "MyToken";
    bytes32 public constant DEFAULT_HASH = 0x1234567890123456789012345678901234567890123456789012345678901234;
    
    // Constant expressions (calculated at compile time)
    uint256 public constant TOKENS_PER_ETHER = 1000;
    uint256 public constant DECIMALS = 18;
    uint256 public constant TOTAL_SUPPLY = MAX_SUPPLY * (10 ** DECIMALS);
    
    // Immutable variables (set once in constructor)
    uint256 public immutable creationTimestamp;
    address public immutable deployer;

    constructor() {
        creationTimestamp = block.timestamp;
        deployer = msg.sender;
    }
    
    function useConstants() public pure returns (uint256) {
        // Using constants in functions
        return MAX_SUPPLY / TOKENS_PER_ETHER;
    }
    
    function checkOwner(address _addr) public pure returns (bool) {
        return _addr == OWNER;
    }
}

EXAMPLE:
contract ExampleB {
    // These  uint are the same
    uint public myUint = 1;        // ✅
    uint256 public myUint256 = 1;  // ✅

    // Are they the same type? YES
    => Both uint and uint256 represent the exact same data type:
    => uint is just an alias for uint256
    => Both are 256-bit unsigned integers (0 to 2²⁵⁶ - 1)
    => Both behave identically in all operations
    => No gas or performance difference
    => Both are state variables


    // These string are the same  
    string public myString = "hello world";
    bytes32 public myStringBytes32 = "hello world";

    But string; 
    => Dynamic length: Can grow/shrink
    => UTF-8 encoded: Supports Unicode characters
    => Stored in storage: More expensive for long strings
    => Size: Uses as many bytes as needed + overhead

    while bytes32;
    => Fixed length: Exactly 32 bytes (256 bits)
    => ASCII/hex encoded: Treats as raw bytes
    => Stored in memory slot: Single storage operation
    => Size: Always 32 bytes, truncated if too long
    => Gas: Deployment gas cost and reading gas cost is cheaper

}


// File-level constants
uint256 constant GLOBAL_CONSTANT = 42;

// Constant arrays (only available for bytes and string)
bytes32 constant ARRAY_HASH = keccak256(abi.encodePacked("example"));