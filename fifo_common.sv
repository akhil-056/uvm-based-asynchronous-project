`define WIDTH 8
`define FIFO_SIZE 16
`define PTR_WIDTH $clog2(`FIFO_SIZE)

class common;
static int match_count;
static int miss_count;
endclass
