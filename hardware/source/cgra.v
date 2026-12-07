module Mux__01a75eee2dc1e11b (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [417:0] in_;
	output reg [208:0] out;
	input wire [0:0] reset;
	input wire [0:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(1 - sel) * 209+:209];
	end
	initial _sv2v_0 = 0;
endmodule
module BypassQueue1EntryRTL__b3b970487908de98 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	output wire [0:0] count;
	input wire [0:0] reset;
	input wire [208:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [208:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	reg [208:0] entry;
	reg [0:0] full;
	wire [0:0] bypass_mux__clk;
	wire [417:0] bypass_mux__in_;
	wire [208:0] bypass_mux__out;
	wire [0:0] bypass_mux__reset;
	wire [0:0] bypass_mux__sel;
	Mux__01a75eee2dc1e11b bypass_mux(
		.clk(bypass_mux__clk),
		.in_(bypass_mux__in_),
		.out(bypass_mux__out),
		.reset(bypass_mux__reset),
		.sel(bypass_mux__sel)
	);
	always @(*) begin : _lambda__s_bypass_queue_q_recv_rdy
		if (_sv2v_0)
			;
		recv__rdy = ~full;
	end
	always @(*) begin : _lambda__s_bypass_queue_q_send_val
		if (_sv2v_0)
			;
		send__val = full | recv__val;
	end
	always @(posedge clk) begin : ff_bypass1
		if (reset)
			full <= 1'd0;
		else
			full <= ~send__rdy & (full | recv__val);
		if ((~send__rdy & ~full) & recv__val)
			entry <= recv__msg;
	end
	assign bypass_mux__clk = clk;
	assign bypass_mux__reset = reset;
	assign bypass_mux__in_[209+:209] = recv__msg;
	assign bypass_mux__in_[0+:209] = entry;
	assign send__msg = bypass_mux__out;
	assign bypass_mux__sel = full;
	assign count = full;
	initial _sv2v_0 = 0;
endmodule
module BypassQueueRTL__0ff1456874621c5a (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [0:0] count;
	input wire [0:0] reset;
	input wire [208:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [208:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] q__clk;
	wire [0:0] q__count;
	wire [0:0] q__reset;
	wire [208:0] q__recv__msg;
	wire [0:0] q__recv__rdy;
	wire [0:0] q__recv__val;
	wire [208:0] q__send__msg;
	wire [0:0] q__send__rdy;
	wire [0:0] q__send__val;
	BypassQueue1EntryRTL__b3b970487908de98 q(
		.clk(q__clk),
		.count(q__count),
		.reset(q__reset),
		.recv__msg(q__recv__msg),
		.recv__rdy(q__recv__rdy),
		.recv__val(q__recv__val),
		.send__msg(q__send__msg),
		.send__rdy(q__send__rdy),
		.send__val(q__send__val)
	);
	assign q__clk = clk;
	assign q__reset = reset;
	assign q__recv__msg = recv__msg;
	assign recv__rdy = q__recv__rdy;
	assign q__recv__val = recv__val;
	assign send__msg = q__send__msg;
	assign q__send__rdy = send__rdy;
	assign send__val = q__send__val;
	assign count = q__count;
endmodule
module NormalQueueCtrlRTL__num_entries_2 (
	clk,
	count,
	raddr,
	recv_rdy,
	recv_val,
	reset,
	send_rdy,
	send_val,
	waddr,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	output reg [1:0] count;
	output wire [0:0] raddr;
	output reg [0:0] recv_rdy;
	input wire [0:0] recv_val;
	input wire [0:0] reset;
	input wire [0:0] send_rdy;
	output reg [0:0] send_val;
	output wire [0:0] waddr;
	output wire [0:0] wen;
	localparam [1:0] __const__num_entries_at__lambda__s_controller_crossbar_input_units_0__queue_ctrl_recv_rdy = 2'd2;
	localparam [1:0] __const__num_entries_at_up_reg = 2'd2;
	reg [0:0] head;
	reg [0:0] recv_xfer;
	reg [0:0] send_xfer;
	reg [0:0] tail;
	always @(*) begin : _lambda__s_controller_crossbar_input_units_0__queue_ctrl_recv_rdy
		if (_sv2v_0)
			;
		recv_rdy = count < __const__num_entries_at__lambda__s_controller_crossbar_input_units_0__queue_ctrl_recv_rdy;
	end
	always @(*) begin : _lambda__s_controller_crossbar_input_units_0__queue_ctrl_recv_xfer
		if (_sv2v_0)
			;
		recv_xfer = recv_val & recv_rdy;
	end
	always @(*) begin : _lambda__s_controller_crossbar_input_units_0__queue_ctrl_send_val
		if (_sv2v_0)
			;
		send_val = count > 2'd0;
	end
	always @(*) begin : _lambda__s_controller_crossbar_input_units_0__queue_ctrl_send_xfer
		if (_sv2v_0)
			;
		send_xfer = send_val & send_rdy;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(posedge clk) begin : up_reg
		if (reset) begin
			head <= 1'd0;
			tail <= 1'd0;
			count <= 2'd0;
		end
		else begin
			if (recv_xfer)
				tail <= (tail < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? tail + 1'd1 : 1'd0);
			if (send_xfer)
				head <= (head < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? head + 1'd1 : 1'd0);
			if (recv_xfer & ~send_xfer)
				count <= count + 2'd1;
			else if (~recv_xfer & send_xfer)
				count <= count - 2'd1;
		end
	end
	assign wen = recv_xfer;
	assign waddr = tail;
	assign raddr = head;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__1014be2a0d37ecdf (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [209:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [209:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [209:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 210+:210] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 210+:210];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__ed1f68a4a325ea1e (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [209:0] recv_msg;
	input wire [0:0] reset;
	output wire [209:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [209:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [209:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__1014be2a0d37ecdf rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:210];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:210] = recv_msg;
endmodule
module NormalQueueRTL__ed1f68a4a325ea1e (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [209:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [209:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [209:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__ed1f68a4a325ea1e dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module InputUnitRTL__a32b341bb5861674 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [209:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queue__clk;
	wire [1:0] queue__count;
	wire [0:0] queue__reset;
	wire [209:0] queue__recv__msg;
	wire [0:0] queue__recv__rdy;
	wire [0:0] queue__recv__val;
	wire [209:0] queue__send__msg;
	wire [0:0] queue__send__rdy;
	wire [0:0] queue__send__val;
	NormalQueueRTL__ed1f68a4a325ea1e queue(
		.clk(queue__clk),
		.count(queue__count),
		.reset(queue__reset),
		.recv__msg(queue__recv__msg),
		.recv__rdy(queue__recv__rdy),
		.recv__val(queue__recv__val),
		.send__msg(queue__send__msg),
		.send__rdy(queue__send__rdy),
		.send__val(queue__send__val)
	);
	assign queue__clk = clk;
	assign queue__reset = reset;
	assign queue__recv__msg = recv__msg;
	assign recv__rdy = queue__recv__rdy;
	assign queue__recv__val = recv__val;
	assign send__msg = queue__send__msg;
	assign queue__send__rdy = send__rdy;
	assign send__val = queue__send__val;
endmodule
module OutputUnitRTL__8b8a1bb0885506a2 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [209:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	assign send__msg = recv__msg;
	assign recv__rdy = send__rdy;
	assign send__val = recv__val;
endmodule
module XbarRouteUnitRTL__9f7c5cbee6716fff (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [209:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [0:0] __const__num_outports_at_up_ru_routing = 1'd1;
	reg [0:0] out_dir;
	wire [0:0] send_val;
	always @(*) begin : up_ru_recv_rdy
		if (_sv2v_0)
			;
		recv__rdy = send__rdy[out_dir+:1] > 1'd0;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_ru_routing
		if (_sv2v_0)
			;
		out_dir = recv__msg[209];
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_up_ru_routing; i = i + 1'd1)
				send__val[sv2v_cast_1(i)+:1] = 1'd0;
		end
		if (recv__val)
			send__val[out_dir+:1] = 1'd1;
	end
	assign send__msg[0+:210] = recv__msg;
	assign send_val[0:0] = send__val[0+:1];
	initial _sv2v_0 = 0;
endmodule
module RegEnRst__Type_Bits6__reset_value_1 (
	clk,
	en,
	in_,
	out,
	reset
);
	input wire [0:0] clk;
	input wire [0:0] en;
	input wire [5:0] in_;
	output reg [5:0] out;
	input wire [0:0] reset;
	localparam [0:0] __const__reset_value_at_up_regenrst = 1'd1;
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(posedge clk) begin : up_regenrst
		if (reset)
			out <= sv2v_cast_6(__const__reset_value_at_up_regenrst);
		else if (en)
			out <= in_;
	end
endmodule
module RoundRobinArbiterEn__nreqs_6 (
	clk,
	en,
	grants,
	reqs,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] en;
	output reg [5:0] grants;
	input wire [5:0] reqs;
	input wire [0:0] reset;
	localparam [2:0] __const__nreqs_at_comb_reqs_int = 3'd6;
	localparam [3:0] __const__nreqsX2_at_comb_reqs_int = 4'd12;
	localparam [2:0] __const__nreqs_at_comb_grants = 3'd6;
	localparam [2:0] __const__nreqs_at_comb_priority_int = 3'd6;
	localparam [3:0] __const__nreqsX2_at_comb_priority_int = 4'd12;
	localparam [3:0] __const__nreqsX2_at_comb_kills = 4'd12;
	localparam [3:0] __const__nreqsX2_at_comb_grants_int = 4'd12;
	reg [11:0] grants_int;
	reg [12:0] kills;
	reg [0:0] priority_en;
	reg [11:0] priority_int;
	reg [11:0] reqs_int;
	wire [0:0] priority_reg__clk;
	wire [0:0] priority_reg__en;
	wire [5:0] priority_reg__in_;
	wire [5:0] priority_reg__out;
	wire [0:0] priority_reg__reset;
	RegEnRst__Type_Bits6__reset_value_1 priority_reg(
		.clk(priority_reg__clk),
		.en(priority_reg__en),
		.in_(priority_reg__in_),
		.out(priority_reg__out),
		.reset(priority_reg__reset)
	);
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : comb_grants
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqs_at_comb_grants; i = i + 1'd1)
				grants[sv2v_cast_3(i)] = grants_int[sv2v_cast_4(i)] | grants_int[sv2v_cast_4(__const__nreqs_at_comb_grants) + sv2v_cast_4(i)];
		end
	end
	always @(*) begin : comb_grants_int
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_grants_int; i = i + 1'd1)
				if (priority_int[sv2v_cast_4(i)])
					grants_int[sv2v_cast_4(i)] = reqs_int[sv2v_cast_4(i)];
				else
					grants_int[sv2v_cast_4(i)] = ~kills[sv2v_cast_4(i)] & reqs_int[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : comb_kills
		if (_sv2v_0)
			;
		kills[4'd0] = 1'd1;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_kills; i = i + 1'd1)
				if (priority_int[sv2v_cast_4(i)])
					kills[sv2v_cast_4(i) + 4'd1] = reqs_int[sv2v_cast_4(i)];
				else
					kills[sv2v_cast_4(i) + 4'd1] = kills[sv2v_cast_4(i)] | (~kills[sv2v_cast_4(i)] & reqs_int[sv2v_cast_4(i)]);
		end
	end
	always @(*) begin : comb_priority_en
		if (_sv2v_0)
			;
		priority_en = (grants != 6'd0) & en;
	end
	always @(*) begin : comb_priority_int
		if (_sv2v_0)
			;
		priority_int[4'd5:4'd0] = priority_reg__out;
		priority_int[4'd11:sv2v_cast_4(__const__nreqs_at_comb_priority_int)] = 6'd0;
	end
	always @(*) begin : comb_reqs_int
		if (_sv2v_0)
			;
		reqs_int[4'd5:4'd0] = reqs;
		reqs_int[4'd11:sv2v_cast_4(__const__nreqs_at_comb_reqs_int)] = reqs;
	end
	assign priority_reg__clk = clk;
	assign priority_reg__reset = reset;
	assign priority_reg__en = priority_en;
	assign priority_reg__in_[5:1] = grants[4:0];
	assign priority_reg__in_[0:0] = grants[5:5];
	initial _sv2v_0 = 0;
endmodule
module Encoder__in_nbits_6__out_nbits_3 (
	clk,
	in_,
	out,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [5:0] in_;
	output reg [2:0] out;
	input wire [0:0] reset;
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : encode
		if (_sv2v_0)
			;
		out = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < 3'd6; i = i + 1'd1)
				if (in_[sv2v_cast_3(i)])
					out = sv2v_cast_3(i);
		end
	end
	initial _sv2v_0 = 0;
endmodule
module Mux__32ea06ea6a4bcb9c (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [1259:0] in_;
	output reg [209:0] out;
	input wire [0:0] reset;
	input wire [2:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(5 - sel) * 210+:210];
	end
	initial _sv2v_0 = 0;
endmodule
module SwitchUnitRTL__f56209eebc896500 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [1259:0] recv__msg;
	output reg [5:0] recv__rdy;
	input wire [5:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [2:0] __const__num_inports_at_up_get_en = 3'd6;
	wire [0:0] arbiter__clk;
	wire [0:0] arbiter__en;
	wire [5:0] arbiter__grants;
	wire [5:0] arbiter__reqs;
	wire [0:0] arbiter__reset;
	RoundRobinArbiterEn__nreqs_6 arbiter(
		.clk(arbiter__clk),
		.en(arbiter__en),
		.grants(arbiter__grants),
		.reqs(arbiter__reqs),
		.reset(arbiter__reset)
	);
	wire [0:0] encoder__clk;
	wire [5:0] encoder__in_;
	wire [2:0] encoder__out;
	wire [0:0] encoder__reset;
	Encoder__in_nbits_6__out_nbits_3 encoder(
		.clk(encoder__clk),
		.in_(encoder__in_),
		.out(encoder__out),
		.reset(encoder__reset)
	);
	wire [0:0] mux__clk;
	wire [1259:0] mux__in_;
	wire [209:0] mux__out;
	wire [0:0] mux__reset;
	wire [2:0] mux__sel;
	Mux__32ea06ea6a4bcb9c mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : up_get_en
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_up_get_en; i = i + 1'd1)
				recv__rdy[5 - sv2v_cast_3(i)+:1] = send__rdy & (mux__sel == sv2v_cast_3(i));
		end
	end
	always @(*) begin : up_send_val
		if (_sv2v_0)
			;
		send__val = arbiter__grants > 6'd0;
	end
	assign arbiter__clk = clk;
	assign arbiter__reset = reset;
	assign arbiter__en = 1'd1;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign send__msg = mux__out;
	assign encoder__clk = clk;
	assign encoder__reset = reset;
	assign encoder__in_ = arbiter__grants;
	assign mux__sel = encoder__out;
	assign arbiter__reqs[0:0] = recv__val[5+:1];
	assign mux__in_[1050+:210] = recv__msg[1050+:210];
	assign arbiter__reqs[1:1] = recv__val[4+:1];
	assign mux__in_[840+:210] = recv__msg[840+:210];
	assign arbiter__reqs[2:2] = recv__val[3+:1];
	assign mux__in_[630+:210] = recv__msg[630+:210];
	assign arbiter__reqs[3:3] = recv__val[2+:1];
	assign mux__in_[420+:210] = recv__msg[420+:210];
	assign arbiter__reqs[4:4] = recv__val[1+:1];
	assign mux__in_[210+:210] = recv__msg[210+:210];
	assign arbiter__reqs[5:5] = recv__val[0+:1];
	assign mux__in_[0+:210] = recv__msg[0+:210];
	initial _sv2v_0 = 0;
endmodule
module XbarRTL__0c2d9f4d73227ed4 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [1259:0] recv__msg;
	output wire [5:0] recv__rdy;
	input wire [5:0] recv__val;
	output wire [209:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] input_units__clk [0:5];
	wire [0:0] input_units__reset [0:5];
	wire [209:0] input_units__recv__msg [0:5];
	wire [0:0] input_units__recv__rdy [0:5];
	wire [0:0] input_units__recv__val [0:5];
	wire [209:0] input_units__send__msg [0:5];
	wire [0:0] input_units__send__rdy [0:5];
	wire [0:0] input_units__send__val [0:5];
	InputUnitRTL__a32b341bb5861674 input_units__0(
		.clk(input_units__clk[0]),
		.reset(input_units__reset[0]),
		.recv__msg(input_units__recv__msg[0]),
		.recv__rdy(input_units__recv__rdy[0]),
		.recv__val(input_units__recv__val[0]),
		.send__msg(input_units__send__msg[0]),
		.send__rdy(input_units__send__rdy[0]),
		.send__val(input_units__send__val[0])
	);
	InputUnitRTL__a32b341bb5861674 input_units__1(
		.clk(input_units__clk[1]),
		.reset(input_units__reset[1]),
		.recv__msg(input_units__recv__msg[1]),
		.recv__rdy(input_units__recv__rdy[1]),
		.recv__val(input_units__recv__val[1]),
		.send__msg(input_units__send__msg[1]),
		.send__rdy(input_units__send__rdy[1]),
		.send__val(input_units__send__val[1])
	);
	InputUnitRTL__a32b341bb5861674 input_units__2(
		.clk(input_units__clk[2]),
		.reset(input_units__reset[2]),
		.recv__msg(input_units__recv__msg[2]),
		.recv__rdy(input_units__recv__rdy[2]),
		.recv__val(input_units__recv__val[2]),
		.send__msg(input_units__send__msg[2]),
		.send__rdy(input_units__send__rdy[2]),
		.send__val(input_units__send__val[2])
	);
	InputUnitRTL__a32b341bb5861674 input_units__3(
		.clk(input_units__clk[3]),
		.reset(input_units__reset[3]),
		.recv__msg(input_units__recv__msg[3]),
		.recv__rdy(input_units__recv__rdy[3]),
		.recv__val(input_units__recv__val[3]),
		.send__msg(input_units__send__msg[3]),
		.send__rdy(input_units__send__rdy[3]),
		.send__val(input_units__send__val[3])
	);
	InputUnitRTL__a32b341bb5861674 input_units__4(
		.clk(input_units__clk[4]),
		.reset(input_units__reset[4]),
		.recv__msg(input_units__recv__msg[4]),
		.recv__rdy(input_units__recv__rdy[4]),
		.recv__val(input_units__recv__val[4]),
		.send__msg(input_units__send__msg[4]),
		.send__rdy(input_units__send__rdy[4]),
		.send__val(input_units__send__val[4])
	);
	InputUnitRTL__a32b341bb5861674 input_units__5(
		.clk(input_units__clk[5]),
		.reset(input_units__reset[5]),
		.recv__msg(input_units__recv__msg[5]),
		.recv__rdy(input_units__recv__rdy[5]),
		.recv__val(input_units__recv__val[5]),
		.send__msg(input_units__send__msg[5]),
		.send__rdy(input_units__send__rdy[5]),
		.send__val(input_units__send__val[5])
	);
	wire [0:0] output_units__clk [0:0];
	wire [0:0] output_units__reset [0:0];
	wire [209:0] output_units__recv__msg [0:0];
	wire [0:0] output_units__recv__rdy [0:0];
	wire [0:0] output_units__recv__val [0:0];
	wire [209:0] output_units__send__msg [0:0];
	wire [0:0] output_units__send__rdy [0:0];
	wire [0:0] output_units__send__val [0:0];
	OutputUnitRTL__8b8a1bb0885506a2 output_units__0(
		.clk(output_units__clk[0]),
		.reset(output_units__reset[0]),
		.recv__msg(output_units__recv__msg[0]),
		.recv__rdy(output_units__recv__rdy[0]),
		.recv__val(output_units__recv__val[0]),
		.send__msg(output_units__send__msg[0]),
		.send__rdy(output_units__send__rdy[0]),
		.send__val(output_units__send__val[0])
	);
	wire [0:0] route_units__clk [0:5];
	wire [0:0] route_units__reset [0:5];
	wire [209:0] route_units__recv__msg [0:5];
	wire [0:0] route_units__recv__rdy [0:5];
	wire [0:0] route_units__recv__val [0:5];
	wire [209:0] route_units__send__msg [0:5];
	wire [0:0] route_units__send__rdy [0:5];
	wire [0:0] route_units__send__val [0:5];
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__0(
		.clk(route_units__clk[0]),
		.reset(route_units__reset[0]),
		.recv__msg(route_units__recv__msg[0]),
		.recv__rdy(route_units__recv__rdy[0]),
		.recv__val(route_units__recv__val[0]),
		.send__msg(route_units__send__msg[0]),
		.send__rdy(route_units__send__rdy[0]),
		.send__val(route_units__send__val[0])
	);
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__1(
		.clk(route_units__clk[1]),
		.reset(route_units__reset[1]),
		.recv__msg(route_units__recv__msg[1]),
		.recv__rdy(route_units__recv__rdy[1]),
		.recv__val(route_units__recv__val[1]),
		.send__msg(route_units__send__msg[1]),
		.send__rdy(route_units__send__rdy[1]),
		.send__val(route_units__send__val[1])
	);
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__2(
		.clk(route_units__clk[2]),
		.reset(route_units__reset[2]),
		.recv__msg(route_units__recv__msg[2]),
		.recv__rdy(route_units__recv__rdy[2]),
		.recv__val(route_units__recv__val[2]),
		.send__msg(route_units__send__msg[2]),
		.send__rdy(route_units__send__rdy[2]),
		.send__val(route_units__send__val[2])
	);
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__3(
		.clk(route_units__clk[3]),
		.reset(route_units__reset[3]),
		.recv__msg(route_units__recv__msg[3]),
		.recv__rdy(route_units__recv__rdy[3]),
		.recv__val(route_units__recv__val[3]),
		.send__msg(route_units__send__msg[3]),
		.send__rdy(route_units__send__rdy[3]),
		.send__val(route_units__send__val[3])
	);
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__4(
		.clk(route_units__clk[4]),
		.reset(route_units__reset[4]),
		.recv__msg(route_units__recv__msg[4]),
		.recv__rdy(route_units__recv__rdy[4]),
		.recv__val(route_units__recv__val[4]),
		.send__msg(route_units__send__msg[4]),
		.send__rdy(route_units__send__rdy[4]),
		.send__val(route_units__send__val[4])
	);
	XbarRouteUnitRTL__9f7c5cbee6716fff route_units__5(
		.clk(route_units__clk[5]),
		.reset(route_units__reset[5]),
		.recv__msg(route_units__recv__msg[5]),
		.recv__rdy(route_units__recv__rdy[5]),
		.recv__val(route_units__recv__val[5]),
		.send__msg(route_units__send__msg[5]),
		.send__rdy(route_units__send__rdy[5]),
		.send__val(route_units__send__val[5])
	);
	wire [0:0] switch_units__clk [0:0];
	wire [0:0] switch_units__reset [0:0];
	wire [1259:0] switch_units__recv__msg [0:0];
	wire [5:0] switch_units__recv__rdy [0:0];
	wire [5:0] switch_units__recv__val [0:0];
	wire [209:0] switch_units__send__msg [0:0];
	wire [0:0] switch_units__send__rdy [0:0];
	wire [0:0] switch_units__send__val [0:0];
	SwitchUnitRTL__f56209eebc896500 switch_units__0(
		.clk(switch_units__clk[0]),
		.reset(switch_units__reset[0]),
		.recv__msg(switch_units__recv__msg[0]),
		.recv__rdy(switch_units__recv__rdy[0]),
		.recv__val(switch_units__recv__val[0]),
		.send__msg(switch_units__send__msg[0]),
		.send__rdy(switch_units__send__rdy[0]),
		.send__val(switch_units__send__val[0])
	);
	assign input_units__clk[0] = clk;
	assign input_units__reset[0] = reset;
	assign input_units__clk[1] = clk;
	assign input_units__reset[1] = reset;
	assign input_units__clk[2] = clk;
	assign input_units__reset[2] = reset;
	assign input_units__clk[3] = clk;
	assign input_units__reset[3] = reset;
	assign input_units__clk[4] = clk;
	assign input_units__reset[4] = reset;
	assign input_units__clk[5] = clk;
	assign input_units__reset[5] = reset;
	assign route_units__clk[0] = clk;
	assign route_units__reset[0] = reset;
	assign route_units__clk[1] = clk;
	assign route_units__reset[1] = reset;
	assign route_units__clk[2] = clk;
	assign route_units__reset[2] = reset;
	assign route_units__clk[3] = clk;
	assign route_units__reset[3] = reset;
	assign route_units__clk[4] = clk;
	assign route_units__reset[4] = reset;
	assign route_units__clk[5] = clk;
	assign route_units__reset[5] = reset;
	assign switch_units__clk[0] = clk;
	assign switch_units__reset[0] = reset;
	assign output_units__clk[0] = clk;
	assign output_units__reset[0] = reset;
	assign input_units__recv__msg[0] = recv__msg[1050+:210];
	assign recv__rdy[5+:1] = input_units__recv__rdy[0];
	assign input_units__recv__val[0] = recv__val[5+:1];
	assign route_units__recv__msg[0] = input_units__send__msg[0];
	assign input_units__send__rdy[0] = route_units__recv__rdy[0];
	assign route_units__recv__val[0] = input_units__send__val[0];
	assign input_units__recv__msg[1] = recv__msg[840+:210];
	assign recv__rdy[4+:1] = input_units__recv__rdy[1];
	assign input_units__recv__val[1] = recv__val[4+:1];
	assign route_units__recv__msg[1] = input_units__send__msg[1];
	assign input_units__send__rdy[1] = route_units__recv__rdy[1];
	assign route_units__recv__val[1] = input_units__send__val[1];
	assign input_units__recv__msg[2] = recv__msg[630+:210];
	assign recv__rdy[3+:1] = input_units__recv__rdy[2];
	assign input_units__recv__val[2] = recv__val[3+:1];
	assign route_units__recv__msg[2] = input_units__send__msg[2];
	assign input_units__send__rdy[2] = route_units__recv__rdy[2];
	assign route_units__recv__val[2] = input_units__send__val[2];
	assign input_units__recv__msg[3] = recv__msg[420+:210];
	assign recv__rdy[2+:1] = input_units__recv__rdy[3];
	assign input_units__recv__val[3] = recv__val[2+:1];
	assign route_units__recv__msg[3] = input_units__send__msg[3];
	assign input_units__send__rdy[3] = route_units__recv__rdy[3];
	assign route_units__recv__val[3] = input_units__send__val[3];
	assign input_units__recv__msg[4] = recv__msg[210+:210];
	assign recv__rdy[1+:1] = input_units__recv__rdy[4];
	assign input_units__recv__val[4] = recv__val[1+:1];
	assign route_units__recv__msg[4] = input_units__send__msg[4];
	assign input_units__send__rdy[4] = route_units__recv__rdy[4];
	assign route_units__recv__val[4] = input_units__send__val[4];
	assign input_units__recv__msg[5] = recv__msg[0+:210];
	assign recv__rdy[0+:1] = input_units__recv__rdy[5];
	assign input_units__recv__val[5] = recv__val[0+:1];
	assign route_units__recv__msg[5] = input_units__send__msg[5];
	assign input_units__send__rdy[5] = route_units__recv__rdy[5];
	assign route_units__recv__val[5] = input_units__send__val[5];
	assign switch_units__recv__msg[0][1050+:210] = route_units__send__msg[0][0+:210];
	assign route_units__send__rdy[0][0+:1] = switch_units__recv__rdy[0][5+:1];
	assign switch_units__recv__val[0][5+:1] = route_units__send__val[0][0+:1];
	assign switch_units__recv__msg[0][840+:210] = route_units__send__msg[1][0+:210];
	assign route_units__send__rdy[1][0+:1] = switch_units__recv__rdy[0][4+:1];
	assign switch_units__recv__val[0][4+:1] = route_units__send__val[1][0+:1];
	assign switch_units__recv__msg[0][630+:210] = route_units__send__msg[2][0+:210];
	assign route_units__send__rdy[2][0+:1] = switch_units__recv__rdy[0][3+:1];
	assign switch_units__recv__val[0][3+:1] = route_units__send__val[2][0+:1];
	assign switch_units__recv__msg[0][420+:210] = route_units__send__msg[3][0+:210];
	assign route_units__send__rdy[3][0+:1] = switch_units__recv__rdy[0][2+:1];
	assign switch_units__recv__val[0][2+:1] = route_units__send__val[3][0+:1];
	assign switch_units__recv__msg[0][210+:210] = route_units__send__msg[4][0+:210];
	assign route_units__send__rdy[4][0+:1] = switch_units__recv__rdy[0][1+:1];
	assign switch_units__recv__val[0][1+:1] = route_units__send__val[4][0+:1];
	assign switch_units__recv__msg[0][0+:210] = route_units__send__msg[5][0+:210];
	assign route_units__send__rdy[5][0+:1] = switch_units__recv__rdy[0][0+:1];
	assign switch_units__recv__val[0][0+:1] = route_units__send__val[5][0+:1];
	assign output_units__recv__msg[0] = switch_units__send__msg[0];
	assign switch_units__send__rdy[0] = output_units__recv__rdy[0];
	assign output_units__recv__val[0] = switch_units__send__val[0];
	assign send__msg[0+:210] = output_units__send__msg[0];
	assign output_units__send__rdy[0] = send__rdy[0+:1];
	assign send__val[0+:1] = output_units__send__val[0];
endmodule
module NormalQueueCtrlRTL__num_entries_16 (
	clk,
	count,
	raddr,
	recv_rdy,
	recv_val,
	reset,
	send_rdy,
	send_val,
	waddr,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	output reg [4:0] count;
	output wire [3:0] raddr;
	output reg [0:0] recv_rdy;
	input wire [0:0] recv_val;
	input wire [0:0] reset;
	input wire [0:0] send_rdy;
	output reg [0:0] send_val;
	output wire [3:0] waddr;
	output wire [0:0] wen;
	localparam [4:0] __const__num_entries_at__lambda__s_controller_global_reduce_unit_queue_ctrl_recv_rdy = 5'd16;
	localparam [4:0] __const__num_entries_at_up_reg = 5'd16;
	reg [3:0] head;
	reg [0:0] recv_xfer;
	reg [0:0] send_xfer;
	reg [3:0] tail;
	always @(*) begin : _lambda__s_controller_global_reduce_unit_queue_ctrl_recv_rdy
		if (_sv2v_0)
			;
		recv_rdy = count < __const__num_entries_at__lambda__s_controller_global_reduce_unit_queue_ctrl_recv_rdy;
	end
	always @(*) begin : _lambda__s_controller_global_reduce_unit_queue_ctrl_recv_xfer
		if (_sv2v_0)
			;
		recv_xfer = recv_val & recv_rdy;
	end
	always @(*) begin : _lambda__s_controller_global_reduce_unit_queue_ctrl_send_val
		if (_sv2v_0)
			;
		send_val = count > 5'd0;
	end
	always @(*) begin : _lambda__s_controller_global_reduce_unit_queue_ctrl_send_xfer
		if (_sv2v_0)
			;
		send_xfer = send_val & send_rdy;
	end
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(posedge clk) begin : up_reg
		if (reset) begin
			head <= 4'd0;
			tail <= 4'd0;
			count <= 5'd0;
		end
		else begin
			if (recv_xfer)
				tail <= (tail < (sv2v_cast_4(__const__num_entries_at_up_reg) - 4'd1) ? tail + 4'd1 : 4'd0);
			if (send_xfer)
				head <= (head < (sv2v_cast_4(__const__num_entries_at_up_reg) - 4'd1) ? head + 4'd1 : 4'd0);
			if (recv_xfer & ~send_xfer)
				count <= count + 5'd1;
			else if (~recv_xfer & send_xfer)
				count <= count - 5'd1;
		end
	end
	assign wen = recv_xfer;
	assign waddr = tail;
	assign raddr = head;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__f1037506997715ff (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [3:0] raddr;
	output reg [208:0] rdata;
	input wire [0:0] reset;
	input wire [3:0] waddr;
	input wire [208:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [208:0] regs [0:15];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 209+:209] = regs[raddr[sv2v_cast_1(i) * 4+:4]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 4+:4]] <= wdata[sv2v_cast_1(i) * 209+:209];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__78eb56d6ef6c307e (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [3:0] raddr;
	input wire [208:0] recv_msg;
	input wire [0:0] reset;
	output wire [208:0] send_msg;
	input wire [3:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [3:0] rf__raddr;
	wire [208:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [3:0] rf__waddr;
	wire [208:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__f1037506997715ff rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:4] = raddr;
	assign send_msg = rf__rdata[0+:209];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:4] = waddr;
	assign rf__wdata[0+:209] = recv_msg;
endmodule
module NormalQueueRTL__78eb56d6ef6c307e (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [4:0] count;
	input wire [0:0] reset;
	input wire [208:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [208:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [4:0] ctrl__count;
	wire [3:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [3:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_16 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [3:0] dpath__raddr;
	wire [208:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [208:0] dpath__send_msg;
	wire [3:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__78eb56d6ef6c307e dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module GlobalReduceUnitRTL__4155ae8098d9b2e3 (
	clk,
	reset,
	recv_count__msg,
	recv_count__rdy,
	recv_count__val,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [208:0] recv_count__msg;
	output wire [0:0] recv_count__rdy;
	input wire [0:0] recv_count__val;
	input wire [208:0] recv_data__msg;
	output reg [0:0] recv_data__rdy;
	input wire [0:0] recv_data__val;
	output reg [209:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD = 5'd18;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL = 5'd19;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	reg [18:0] receiving_count;
	reg [18:0] reduce_add_value;
	reg [18:0] reduce_mul_value;
	reg [18:0] sending_count;
	reg [18:0] target_count;
	wire [0:0] queue__clk;
	wire [4:0] queue__count;
	wire [0:0] queue__reset;
	reg [208:0] queue__recv__msg;
	wire [0:0] queue__recv__rdy;
	reg [0:0] queue__recv__val;
	wire [208:0] queue__send__msg;
	reg [0:0] queue__send__rdy;
	wire [0:0] queue__send__val;
	NormalQueueRTL__78eb56d6ef6c307e queue(
		.clk(queue__clk),
		.count(queue__count),
		.reset(queue__reset),
		.recv__msg(queue__recv__msg),
		.recv__rdy(queue__recv__rdy),
		.recv__val(queue__recv__val),
		.send__msg(queue__send__msg),
		.send__rdy(queue__send__rdy),
		.send__val(queue__send__val)
	);
	always @(*) begin : set_recv_rdy
		if (_sv2v_0)
			;
		recv_data__rdy = 1'd0;
		queue__recv__val = 1'd0;
		queue__recv__msg = 209'h00000000000000000000000000000000000000000000000000000;
		if (target_count[18-:16] > receiving_count[18-:16]) begin
			recv_data__rdy = queue__recv__rdy;
			queue__recv__msg = recv_data__msg;
			queue__recv__val = recv_data__val;
		end
	end
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : update_send
		if (_sv2v_0)
			;
		send__msg = 210'h00000000000000000000000000000000000000000000000000000;
		send__val = 1'd0;
		queue__send__rdy = 1'd0;
		if ((target_count[18-:16] > 16'd0) & (receiving_count[18-:16] == target_count[18-:16])) begin
			if (queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD)) begin
				send__msg[179-:6] = sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE);
				send__msg[173-:19] = reduce_add_value;
			end
			else if (queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL)) begin
				send__msg[179-:6] = sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE);
				send__msg[173-:19] = reduce_mul_value;
			end
			send__msg[208] = queue__send__msg[207];
			send__msg[207] = queue__send__msg[208];
			send__msg[206] = queue__send__msg[204];
			send__msg[205] = queue__send__msg[203];
			send__msg[204] = queue__send__msg[206];
			send__msg[203] = queue__send__msg[205];
			send__msg[202-:5] = queue__send__msg[197-:5];
			send__msg[197-:5] = queue__send__msg[202-:5];
			queue__send__rdy = send__rdy;
			send__val = queue__send__val;
		end
	end
	always @(posedge clk) begin : accumulate_value
		if (reset | (sending_count == target_count)) begin
			reduce_add_value <= 19'h00000;
			reduce_mul_value <= 19'h00008;
		end
		else if (recv_data__val & recv_data__rdy) begin
			if (recv_data__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD))
				reduce_add_value <= {reduce_add_value[18-:16] + recv_data__msg[173-:16], recv_data__msg[157], 2'h0};
			else if (recv_data__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL))
				reduce_mul_value <= {reduce_mul_value[18-:16] * recv_data__msg[173-:16], recv_data__msg[157], 2'h0};
		end
	end
	always @(posedge clk) begin : update_count
		if (reset) begin
			target_count <= 19'h00000;
			receiving_count <= 19'h00000;
			sending_count <= 19'h00000;
		end
		else begin
			if (recv_count__val & recv_count__rdy)
				target_count <= {recv_count__msg[173-:16], 3'h0};
			if (recv_data__val & recv_data__rdy)
				receiving_count <= {receiving_count[18-:16] + 16'd1, 3'h0};
			if (send__rdy & send__val)
				sending_count <= {sending_count[18-:16] + 16'd1, 3'h0};
			else if (((sending_count == receiving_count) & (sending_count == target_count)) & (target_count[18-:16] > 16'd0)) begin
				sending_count <= 19'h00000;
				receiving_count <= 19'h00000;
			end
		end
	end
	assign queue__clk = clk;
	assign queue__reset = reset;
	assign recv_count__rdy = 1'd1;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__6baceaad8175944a (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [204:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [204:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [204:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 205+:205] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 205+:205];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__0a29fdf63eb28e40 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [204:0] recv_msg;
	input wire [0:0] reset;
	output wire [204:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [204:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [204:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__6baceaad8175944a rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:205];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:205] = recv_msg;
endmodule
module NormalQueueRTL__0a29fdf63eb28e40 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [204:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [204:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [204:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__0a29fdf63eb28e40 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module RegisterFile__38d6dedf32d7a159 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [208:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [208:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [208:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 209+:209] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 209+:209];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__5c5915d11290112f (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [208:0] recv_msg;
	input wire [0:0] reset;
	output wire [208:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [208:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [208:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__38d6dedf32d7a159 rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:209];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:209] = recv_msg;
endmodule
module NormalQueueRTL__5c5915d11290112f (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [208:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [208:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [208:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [208:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__5c5915d11290112f dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module ChannelRTL__487741a652f6f78e (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [208:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [208:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queues__clk [0:0];
	wire [1:0] queues__count [0:0];
	wire [0:0] queues__reset [0:0];
	wire [208:0] queues__recv__msg [0:0];
	wire [0:0] queues__recv__rdy [0:0];
	wire [0:0] queues__recv__val [0:0];
	wire [208:0] queues__send__msg [0:0];
	wire [0:0] queues__send__rdy [0:0];
	wire [0:0] queues__send__val [0:0];
	NormalQueueRTL__5c5915d11290112f queues__0(
		.clk(queues__clk[0]),
		.count(queues__count[0]),
		.reset(queues__reset[0]),
		.recv__msg(queues__recv__msg[0]),
		.recv__rdy(queues__recv__rdy[0]),
		.recv__val(queues__recv__val[0]),
		.send__msg(queues__send__msg[0]),
		.send__rdy(queues__send__rdy[0]),
		.send__val(queues__send__val[0])
	);
	assign queues__clk[0] = clk;
	assign queues__reset[0] = reset;
	assign queues__recv__msg[0] = recv__msg;
	assign recv__rdy = queues__recv__rdy[0];
	assign queues__recv__val[0] = recv__val;
	assign send__msg = queues__send__msg[0];
	assign queues__send__rdy[0] = send__rdy;
	assign send__val = queues__send__val[0];
endmodule
module ControllerRTL__2dd25490dd3ae9a4 (
	cgra_id,
	clk,
	reset,
	recv_from_cpu_pkt__msg,
	recv_from_cpu_pkt__rdy,
	recv_from_cpu_pkt__val,
	recv_from_ctrl_ring_pkt__msg,
	recv_from_ctrl_ring_pkt__rdy,
	recv_from_ctrl_ring_pkt__val,
	recv_from_inter_cgra_noc__msg,
	recv_from_inter_cgra_noc__rdy,
	recv_from_inter_cgra_noc__val,
	recv_from_tile_load_request_pkt__msg,
	recv_from_tile_load_request_pkt__rdy,
	recv_from_tile_load_request_pkt__val,
	recv_from_tile_load_response_pkt__msg,
	recv_from_tile_load_response_pkt__rdy,
	recv_from_tile_load_response_pkt__val,
	recv_from_tile_store_request_pkt__msg,
	recv_from_tile_store_request_pkt__rdy,
	recv_from_tile_store_request_pkt__val,
	send_to_cpu_pkt__msg,
	send_to_cpu_pkt__rdy,
	send_to_cpu_pkt__val,
	send_to_ctrl_ring_pkt__msg,
	send_to_ctrl_ring_pkt__rdy,
	send_to_ctrl_ring_pkt__val,
	send_to_inter_cgra_noc__msg,
	send_to_inter_cgra_noc__rdy,
	send_to_inter_cgra_noc__val,
	send_to_mem_load_request__msg,
	send_to_mem_load_request__rdy,
	send_to_mem_load_request__val,
	send_to_mem_store_request__msg,
	send_to_mem_store_request__rdy,
	send_to_mem_store_request__val,
	send_to_tile_load_response__msg,
	send_to_tile_load_response__rdy,
	send_to_tile_load_response__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [204:0] recv_from_cpu_pkt__msg;
	output wire [0:0] recv_from_cpu_pkt__rdy;
	input wire [0:0] recv_from_cpu_pkt__val;
	input wire [204:0] recv_from_ctrl_ring_pkt__msg;
	output reg [0:0] recv_from_ctrl_ring_pkt__rdy;
	input wire [0:0] recv_from_ctrl_ring_pkt__val;
	input wire [208:0] recv_from_inter_cgra_noc__msg;
	output reg [0:0] recv_from_inter_cgra_noc__rdy;
	input wire [0:0] recv_from_inter_cgra_noc__val;
	input wire [208:0] recv_from_tile_load_request_pkt__msg;
	output wire [0:0] recv_from_tile_load_request_pkt__rdy;
	input wire [0:0] recv_from_tile_load_request_pkt__val;
	input wire [208:0] recv_from_tile_load_response_pkt__msg;
	output wire [0:0] recv_from_tile_load_response_pkt__rdy;
	input wire [0:0] recv_from_tile_load_response_pkt__val;
	input wire [208:0] recv_from_tile_store_request_pkt__msg;
	output wire [0:0] recv_from_tile_store_request_pkt__rdy;
	input wire [0:0] recv_from_tile_store_request_pkt__val;
	output wire [204:0] send_to_cpu_pkt__msg;
	input wire [0:0] send_to_cpu_pkt__rdy;
	output wire [0:0] send_to_cpu_pkt__val;
	output reg [204:0] send_to_ctrl_ring_pkt__msg;
	input wire [0:0] send_to_ctrl_ring_pkt__rdy;
	output reg [0:0] send_to_ctrl_ring_pkt__val;
	output reg [208:0] send_to_inter_cgra_noc__msg;
	input wire [0:0] send_to_inter_cgra_noc__rdy;
	output reg [0:0] send_to_inter_cgra_noc__val;
	output wire [208:0] send_to_mem_load_request__msg;
	input wire [0:0] send_to_mem_load_request__rdy;
	output wire [0:0] send_to_mem_load_request__val;
	output wire [208:0] send_to_mem_store_request__msg;
	input wire [0:0] send_to_mem_store_request__rdy;
	output wire [0:0] send_to_mem_store_request__val;
	output wire [208:0] send_to_tile_load_response__msg;
	input wire [0:0] send_to_tile_load_response__rdy;
	output wire [0:0] send_to_tile_load_response__val;
	localparam [2:0] __const__CONTROLLER_CROSSBAR_INPORTS = 3'd6;
	localparam [4:0] __const__num_tiles_at_update_received_msg = 5'd16;
	localparam [3:0] __const__CMD_LOAD_REQUEST = 4'd10;
	localparam [3:0] __const__CMD_STORE_REQUEST = 4'd12;
	localparam [3:0] __const__CMD_LOAD_RESPONSE = 4'd11;
	localparam [3:0] __const__CMD_COMPLETE = 4'd14;
	localparam [4:0] __const__CMD_LEAF_COUNTER_COMPLETE = 5'd31;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD = 5'd18;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_COUNT = 5'd17;
	localparam [1:0] __const__CMD_CONFIG = 2'd3;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU = 3'd4;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR = 3'd5;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR = 3'd6;
	localparam [2:0] __const__CMD_CONFIG_TOTAL_CTRL_COUNT = 3'd7;
	localparam [3:0] __const__CMD_CONFIG_COUNT_PER_ITER = 4'd8;
	localparam [3:0] __const__CMD_CONFIG_CTRL_LOWER_BOUND = 4'd9;
	localparam [3:0] __const__CMD_CONST = 4'd13;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_START_ADDR = 5'd23;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_STRIDE = 5'd24;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_END_ADDR = 5'd25;
	localparam [0:0] __const__CMD_PAUSE = 1'd1;
	localparam [4:0] __const__CMD_PRESERVE = 5'd22;
	localparam [3:0] __const__CMD_RESUME = 4'd15;
	localparam [4:0] __const__CMD_RECORD_PHI_ADDR = 5'd16;
	localparam [1:0] __const__CMD_TERMINATE = 2'd2;
	localparam [0:0] __const__CMD_LAUNCH = 1'd0;
	localparam [4:0] __const__CMD_CONFIG_LOOP_LOWER = 5'd28;
	localparam [4:0] __const__CMD_CONFIG_LOOP_UPPER = 5'd29;
	localparam [4:0] __const__CMD_CONFIG_LOOP_STEP = 5'd30;
	localparam [3:0] __const__addr_offset_nbits_at_capture_addr_dst_id = 4'd8;
	wire [0:0] addr2controller_lut [0:0];
	reg [0:0] addr_dst_id;
	wire [0:0] idTo2d_x_lut [0:0];
	wire [0:0] idTo2d_y_lut [0:0];
	wire [0:0] crossbar__clk;
	wire [0:0] crossbar__reset;
	reg [1259:0] crossbar__recv__msg;
	wire [5:0] crossbar__recv__rdy;
	reg [5:0] crossbar__recv__val;
	wire [209:0] crossbar__send__msg;
	reg [0:0] crossbar__send__rdy;
	wire [0:0] crossbar__send__val;
	XbarRTL__0c2d9f4d73227ed4 crossbar(
		.clk(crossbar__clk),
		.reset(crossbar__reset),
		.recv__msg(crossbar__recv__msg),
		.recv__rdy(crossbar__recv__rdy),
		.recv__val(crossbar__recv__val),
		.send__msg(crossbar__send__msg),
		.send__rdy(crossbar__send__rdy),
		.send__val(crossbar__send__val)
	);
	wire [0:0] global_reduce_unit__clk;
	wire [0:0] global_reduce_unit__reset;
	reg [208:0] global_reduce_unit__recv_count__msg;
	wire [0:0] global_reduce_unit__recv_count__rdy;
	reg [0:0] global_reduce_unit__recv_count__val;
	reg [208:0] global_reduce_unit__recv_data__msg;
	wire [0:0] global_reduce_unit__recv_data__rdy;
	reg [0:0] global_reduce_unit__recv_data__val;
	wire [209:0] global_reduce_unit__send__msg;
	reg [0:0] global_reduce_unit__send__rdy;
	wire [0:0] global_reduce_unit__send__val;
	GlobalReduceUnitRTL__4155ae8098d9b2e3 global_reduce_unit(
		.clk(global_reduce_unit__clk),
		.reset(global_reduce_unit__reset),
		.recv_count__msg(global_reduce_unit__recv_count__msg),
		.recv_count__rdy(global_reduce_unit__recv_count__rdy),
		.recv_count__val(global_reduce_unit__recv_count__val),
		.recv_data__msg(global_reduce_unit__recv_data__msg),
		.recv_data__rdy(global_reduce_unit__recv_data__rdy),
		.recv_data__val(global_reduce_unit__recv_data__val),
		.send__msg(global_reduce_unit__send__msg),
		.send__rdy(global_reduce_unit__send__rdy),
		.send__val(global_reduce_unit__send__val)
	);
	wire [0:0] recv_from_cpu_pkt_queue__clk;
	wire [1:0] recv_from_cpu_pkt_queue__count;
	wire [0:0] recv_from_cpu_pkt_queue__reset;
	wire [204:0] recv_from_cpu_pkt_queue__recv__msg;
	wire [0:0] recv_from_cpu_pkt_queue__recv__rdy;
	wire [0:0] recv_from_cpu_pkt_queue__recv__val;
	wire [204:0] recv_from_cpu_pkt_queue__send__msg;
	reg [0:0] recv_from_cpu_pkt_queue__send__rdy;
	wire [0:0] recv_from_cpu_pkt_queue__send__val;
	NormalQueueRTL__0a29fdf63eb28e40 recv_from_cpu_pkt_queue(
		.clk(recv_from_cpu_pkt_queue__clk),
		.count(recv_from_cpu_pkt_queue__count),
		.reset(recv_from_cpu_pkt_queue__reset),
		.recv__msg(recv_from_cpu_pkt_queue__recv__msg),
		.recv__rdy(recv_from_cpu_pkt_queue__recv__rdy),
		.recv__val(recv_from_cpu_pkt_queue__recv__val),
		.send__msg(recv_from_cpu_pkt_queue__send__msg),
		.send__rdy(recv_from_cpu_pkt_queue__send__rdy),
		.send__val(recv_from_cpu_pkt_queue__send__val)
	);
	wire [0:0] recv_from_tile_load_request_pkt_queue__clk;
	wire [0:0] recv_from_tile_load_request_pkt_queue__reset;
	wire [208:0] recv_from_tile_load_request_pkt_queue__recv__msg;
	wire [0:0] recv_from_tile_load_request_pkt_queue__recv__rdy;
	wire [0:0] recv_from_tile_load_request_pkt_queue__recv__val;
	wire [208:0] recv_from_tile_load_request_pkt_queue__send__msg;
	reg [0:0] recv_from_tile_load_request_pkt_queue__send__rdy;
	wire [0:0] recv_from_tile_load_request_pkt_queue__send__val;
	ChannelRTL__487741a652f6f78e recv_from_tile_load_request_pkt_queue(
		.clk(recv_from_tile_load_request_pkt_queue__clk),
		.reset(recv_from_tile_load_request_pkt_queue__reset),
		.recv__msg(recv_from_tile_load_request_pkt_queue__recv__msg),
		.recv__rdy(recv_from_tile_load_request_pkt_queue__recv__rdy),
		.recv__val(recv_from_tile_load_request_pkt_queue__recv__val),
		.send__msg(recv_from_tile_load_request_pkt_queue__send__msg),
		.send__rdy(recv_from_tile_load_request_pkt_queue__send__rdy),
		.send__val(recv_from_tile_load_request_pkt_queue__send__val)
	);
	wire [0:0] recv_from_tile_load_response_pkt_queue__clk;
	wire [0:0] recv_from_tile_load_response_pkt_queue__reset;
	wire [208:0] recv_from_tile_load_response_pkt_queue__recv__msg;
	wire [0:0] recv_from_tile_load_response_pkt_queue__recv__rdy;
	wire [0:0] recv_from_tile_load_response_pkt_queue__recv__val;
	wire [208:0] recv_from_tile_load_response_pkt_queue__send__msg;
	reg [0:0] recv_from_tile_load_response_pkt_queue__send__rdy;
	wire [0:0] recv_from_tile_load_response_pkt_queue__send__val;
	ChannelRTL__487741a652f6f78e recv_from_tile_load_response_pkt_queue(
		.clk(recv_from_tile_load_response_pkt_queue__clk),
		.reset(recv_from_tile_load_response_pkt_queue__reset),
		.recv__msg(recv_from_tile_load_response_pkt_queue__recv__msg),
		.recv__rdy(recv_from_tile_load_response_pkt_queue__recv__rdy),
		.recv__val(recv_from_tile_load_response_pkt_queue__recv__val),
		.send__msg(recv_from_tile_load_response_pkt_queue__send__msg),
		.send__rdy(recv_from_tile_load_response_pkt_queue__send__rdy),
		.send__val(recv_from_tile_load_response_pkt_queue__send__val)
	);
	wire [0:0] recv_from_tile_store_request_pkt_queue__clk;
	wire [0:0] recv_from_tile_store_request_pkt_queue__reset;
	wire [208:0] recv_from_tile_store_request_pkt_queue__recv__msg;
	wire [0:0] recv_from_tile_store_request_pkt_queue__recv__rdy;
	wire [0:0] recv_from_tile_store_request_pkt_queue__recv__val;
	wire [208:0] recv_from_tile_store_request_pkt_queue__send__msg;
	reg [0:0] recv_from_tile_store_request_pkt_queue__send__rdy;
	wire [0:0] recv_from_tile_store_request_pkt_queue__send__val;
	ChannelRTL__487741a652f6f78e recv_from_tile_store_request_pkt_queue(
		.clk(recv_from_tile_store_request_pkt_queue__clk),
		.reset(recv_from_tile_store_request_pkt_queue__reset),
		.recv__msg(recv_from_tile_store_request_pkt_queue__recv__msg),
		.recv__rdy(recv_from_tile_store_request_pkt_queue__recv__rdy),
		.recv__val(recv_from_tile_store_request_pkt_queue__recv__val),
		.send__msg(recv_from_tile_store_request_pkt_queue__send__msg),
		.send__rdy(recv_from_tile_store_request_pkt_queue__send__rdy),
		.send__val(recv_from_tile_store_request_pkt_queue__send__val)
	);
	wire [0:0] send_to_cpu_pkt_queue__clk;
	wire [1:0] send_to_cpu_pkt_queue__count;
	wire [0:0] send_to_cpu_pkt_queue__reset;
	reg [204:0] send_to_cpu_pkt_queue__recv__msg;
	wire [0:0] send_to_cpu_pkt_queue__recv__rdy;
	reg [0:0] send_to_cpu_pkt_queue__recv__val;
	wire [204:0] send_to_cpu_pkt_queue__send__msg;
	wire [0:0] send_to_cpu_pkt_queue__send__rdy;
	wire [0:0] send_to_cpu_pkt_queue__send__val;
	NormalQueueRTL__0a29fdf63eb28e40 send_to_cpu_pkt_queue(
		.clk(send_to_cpu_pkt_queue__clk),
		.count(send_to_cpu_pkt_queue__count),
		.reset(send_to_cpu_pkt_queue__reset),
		.recv__msg(send_to_cpu_pkt_queue__recv__msg),
		.recv__rdy(send_to_cpu_pkt_queue__recv__rdy),
		.recv__val(send_to_cpu_pkt_queue__recv__val),
		.send__msg(send_to_cpu_pkt_queue__send__msg),
		.send__rdy(send_to_cpu_pkt_queue__send__rdy),
		.send__val(send_to_cpu_pkt_queue__send__val)
	);
	wire [0:0] send_to_mem_load_request_queue__clk;
	wire [0:0] send_to_mem_load_request_queue__reset;
	reg [208:0] send_to_mem_load_request_queue__recv__msg;
	wire [0:0] send_to_mem_load_request_queue__recv__rdy;
	reg [0:0] send_to_mem_load_request_queue__recv__val;
	wire [208:0] send_to_mem_load_request_queue__send__msg;
	wire [0:0] send_to_mem_load_request_queue__send__rdy;
	wire [0:0] send_to_mem_load_request_queue__send__val;
	ChannelRTL__487741a652f6f78e send_to_mem_load_request_queue(
		.clk(send_to_mem_load_request_queue__clk),
		.reset(send_to_mem_load_request_queue__reset),
		.recv__msg(send_to_mem_load_request_queue__recv__msg),
		.recv__rdy(send_to_mem_load_request_queue__recv__rdy),
		.recv__val(send_to_mem_load_request_queue__recv__val),
		.send__msg(send_to_mem_load_request_queue__send__msg),
		.send__rdy(send_to_mem_load_request_queue__send__rdy),
		.send__val(send_to_mem_load_request_queue__send__val)
	);
	wire [0:0] send_to_mem_store_request_queue__clk;
	wire [0:0] send_to_mem_store_request_queue__reset;
	reg [208:0] send_to_mem_store_request_queue__recv__msg;
	wire [0:0] send_to_mem_store_request_queue__recv__rdy;
	reg [0:0] send_to_mem_store_request_queue__recv__val;
	wire [208:0] send_to_mem_store_request_queue__send__msg;
	wire [0:0] send_to_mem_store_request_queue__send__rdy;
	wire [0:0] send_to_mem_store_request_queue__send__val;
	ChannelRTL__487741a652f6f78e send_to_mem_store_request_queue(
		.clk(send_to_mem_store_request_queue__clk),
		.reset(send_to_mem_store_request_queue__reset),
		.recv__msg(send_to_mem_store_request_queue__recv__msg),
		.recv__rdy(send_to_mem_store_request_queue__recv__rdy),
		.recv__val(send_to_mem_store_request_queue__recv__val),
		.send__msg(send_to_mem_store_request_queue__send__msg),
		.send__rdy(send_to_mem_store_request_queue__send__rdy),
		.send__val(send_to_mem_store_request_queue__send__val)
	);
	wire [0:0] send_to_tile_load_response_queue__clk;
	wire [0:0] send_to_tile_load_response_queue__reset;
	reg [208:0] send_to_tile_load_response_queue__recv__msg;
	wire [0:0] send_to_tile_load_response_queue__recv__rdy;
	reg [0:0] send_to_tile_load_response_queue__recv__val;
	wire [208:0] send_to_tile_load_response_queue__send__msg;
	wire [0:0] send_to_tile_load_response_queue__send__rdy;
	wire [0:0] send_to_tile_load_response_queue__send__val;
	ChannelRTL__487741a652f6f78e send_to_tile_load_response_queue(
		.clk(send_to_tile_load_response_queue__clk),
		.reset(send_to_tile_load_response_queue__reset),
		.recv__msg(send_to_tile_load_response_queue__recv__msg),
		.recv__rdy(send_to_tile_load_response_queue__recv__rdy),
		.recv__val(send_to_tile_load_response_queue__recv__val),
		.send__msg(send_to_tile_load_response_queue__send__msg),
		.send__rdy(send_to_tile_load_response_queue__send__rdy),
		.send__val(send_to_tile_load_response_queue__send__val)
	);
	reg [0:0] __tmpvar__update_received_msg_kLoadRequestInportIdx;
	reg [0:0] __tmpvar__update_received_msg_kLoadResponseInportIdx;
	reg [1:0] __tmpvar__update_received_msg_kStoreRequestInportIdx;
	reg [1:0] __tmpvar__update_received_msg_kFromCpuCtrlAndDataIdx;
	reg [2:0] __tmpvar__update_received_msg_kFromInterTileRingIdx;
	reg [2:0] __tmpvar__update_received_msg_kFromReduceUnitIdx;
	reg [208:0] __tmpvar__update_received_msg_received_pkt;
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : capture_addr_dst_id
		if (_sv2v_0)
			;
		addr_dst_id = addr2controller_lut[sv2v_cast_1(crossbar__send__msg[(1'd0 * 210) + 154-:8] >> __const__addr_offset_nbits_at_capture_addr_dst_id)];
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : update_received_msg
		if (_sv2v_0)
			;
		__tmpvar__update_received_msg_kLoadRequestInportIdx = 1'd0;
		__tmpvar__update_received_msg_kLoadResponseInportIdx = 1'd1;
		__tmpvar__update_received_msg_kStoreRequestInportIdx = 2'd2;
		__tmpvar__update_received_msg_kFromCpuCtrlAndDataIdx = 2'd3;
		__tmpvar__update_received_msg_kFromInterTileRingIdx = 3'd4;
		__tmpvar__update_received_msg_kFromReduceUnitIdx = 3'd5;
		send_to_cpu_pkt_queue__recv__val = 1'd0;
		send_to_cpu_pkt_queue__recv__msg = 205'h0000000000000000000000000000000000000000000000000000;
		recv_from_ctrl_ring_pkt__rdy = 1'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__CONTROLLER_CROSSBAR_INPORTS; i = i + 1'd1)
				begin
					crossbar__recv__val[5 - sv2v_cast_3(i)+:1] = 1'd0;
					crossbar__recv__msg[(5 - sv2v_cast_3(i)) * 210+:210] = 210'h00000000000000000000000000000000000000000000000000000;
				end
		end
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kFromInterTileRingIdx+:1] = recv_from_ctrl_ring_pkt__val;
		recv_from_ctrl_ring_pkt__rdy = crossbar__recv__rdy[5 - __tmpvar__update_received_msg_kFromInterTileRingIdx+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kFromInterTileRingIdx) * 210+:210] = {1'd0, cgra_id, recv_from_ctrl_ring_pkt__msg[193], idTo2d_x_lut[cgra_id], idTo2d_y_lut[cgra_id], recv_from_ctrl_ring_pkt__msg[190], recv_from_ctrl_ring_pkt__msg[189], recv_from_ctrl_ring_pkt__msg[204-:5], recv_from_ctrl_ring_pkt__msg[199-:5], 13'h0000, recv_from_ctrl_ring_pkt__msg[179-:180]};
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kLoadRequestInportIdx+:1] = recv_from_tile_load_request_pkt_queue__send__val;
		recv_from_tile_load_request_pkt_queue__send__rdy = crossbar__recv__rdy[5 - sv2v_cast_3(__tmpvar__update_received_msg_kLoadRequestInportIdx)+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kLoadRequestInportIdx) * 210+:210] = {1'd0, recv_from_tile_load_request_pkt_queue__send__msg};
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kStoreRequestInportIdx+:1] = recv_from_tile_store_request_pkt_queue__send__val;
		recv_from_tile_store_request_pkt_queue__send__rdy = crossbar__recv__rdy[5 - sv2v_cast_3(__tmpvar__update_received_msg_kStoreRequestInportIdx)+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kStoreRequestInportIdx) * 210+:210] = {1'd0, recv_from_tile_store_request_pkt_queue__send__msg};
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kLoadResponseInportIdx+:1] = recv_from_tile_load_response_pkt_queue__send__val;
		recv_from_tile_load_response_pkt_queue__send__rdy = crossbar__recv__rdy[5 - sv2v_cast_3(__tmpvar__update_received_msg_kLoadResponseInportIdx)+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kLoadResponseInportIdx) * 210+:210] = {1'd0, recv_from_tile_load_response_pkt_queue__send__msg};
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kFromReduceUnitIdx+:1] = global_reduce_unit__send__val;
		global_reduce_unit__send__rdy = crossbar__recv__rdy[5 - __tmpvar__update_received_msg_kFromReduceUnitIdx+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kFromReduceUnitIdx) * 210+:210] = global_reduce_unit__send__msg;
		crossbar__recv__val[5 - __tmpvar__update_received_msg_kFromCpuCtrlAndDataIdx+:1] = recv_from_cpu_pkt_queue__send__val;
		recv_from_cpu_pkt_queue__send__rdy = crossbar__recv__rdy[5 - sv2v_cast_3(__tmpvar__update_received_msg_kFromCpuCtrlAndDataIdx)+:1];
		crossbar__recv__msg[(5 - __tmpvar__update_received_msg_kFromCpuCtrlAndDataIdx) * 210+:210] = {1'd0, cgra_id, recv_from_cpu_pkt_queue__send__msg[193], 2'h0, idTo2d_x_lut[recv_from_cpu_pkt_queue__send__msg[193]], idTo2d_y_lut[recv_from_cpu_pkt_queue__send__msg[193]], __const__num_tiles_at_update_received_msg, recv_from_cpu_pkt_queue__send__msg[199-:5], 13'h0000, recv_from_cpu_pkt_queue__send__msg[179-:180]};
		send_to_mem_load_request_queue__recv__val = 1'd0;
		send_to_mem_store_request_queue__recv__val = 1'd0;
		send_to_tile_load_response_queue__recv__val = 1'd0;
		send_to_mem_load_request_queue__recv__msg = 209'h00000000000000000000000000000000000000000000000000000;
		send_to_mem_store_request_queue__recv__msg = 209'h00000000000000000000000000000000000000000000000000000;
		send_to_tile_load_response_queue__recv__msg = 209'h00000000000000000000000000000000000000000000000000000;
		recv_from_inter_cgra_noc__rdy = 1'd0;
		send_to_ctrl_ring_pkt__val = 1'd0;
		send_to_ctrl_ring_pkt__msg = 205'h0000000000000000000000000000000000000000000000000000;
		global_reduce_unit__recv_count__val = 1'd0;
		global_reduce_unit__recv_count__msg = 209'h00000000000000000000000000000000000000000000000000000;
		global_reduce_unit__recv_data__val = 1'd0;
		global_reduce_unit__recv_data__msg = 209'h00000000000000000000000000000000000000000000000000000;
		__tmpvar__update_received_msg_received_pkt = recv_from_inter_cgra_noc__msg;
		if (recv_from_inter_cgra_noc__val) begin
			if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_LOAD_REQUEST)) begin
				send_to_mem_load_request_queue__recv__val = 1'd1;
				if (send_to_mem_load_request_queue__recv__rdy) begin
					recv_from_inter_cgra_noc__rdy = 1'd1;
					send_to_mem_load_request_queue__recv__msg = __tmpvar__update_received_msg_received_pkt;
				end
			end
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_STORE_REQUEST)) begin
				send_to_mem_store_request_queue__recv__msg = __tmpvar__update_received_msg_received_pkt;
				send_to_mem_store_request_queue__recv__val = 1'd1;
				if (send_to_mem_store_request_queue__recv__rdy)
					recv_from_inter_cgra_noc__rdy = 1'd1;
			end
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_LOAD_RESPONSE)) begin
				if (recv_from_inter_cgra_noc__msg[197-:5] == __const__num_tiles_at_update_received_msg) begin
					recv_from_inter_cgra_noc__rdy = send_to_cpu_pkt_queue__recv__rdy;
					send_to_cpu_pkt_queue__recv__val = 1'd1;
					send_to_cpu_pkt_queue__recv__msg = {recv_from_inter_cgra_noc__msg[202-:5], recv_from_inter_cgra_noc__msg[197-:5], recv_from_inter_cgra_noc__msg[208], recv_from_inter_cgra_noc__msg[207], recv_from_inter_cgra_noc__msg[206], recv_from_inter_cgra_noc__msg[205], recv_from_inter_cgra_noc__msg[204], recv_from_inter_cgra_noc__msg[203], 9'h000, recv_from_inter_cgra_noc__msg[179-:180]};
				end
				else begin
					recv_from_inter_cgra_noc__rdy = send_to_tile_load_response_queue__recv__rdy;
					send_to_tile_load_response_queue__recv__msg = __tmpvar__update_received_msg_received_pkt;
					send_to_tile_load_response_queue__recv__val = 1'd1;
				end
			end
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_COMPLETE)) begin
				recv_from_inter_cgra_noc__rdy = send_to_cpu_pkt_queue__recv__rdy;
				send_to_cpu_pkt_queue__recv__val = 1'd1;
				send_to_cpu_pkt_queue__recv__msg = {recv_from_inter_cgra_noc__msg[202-:5], recv_from_inter_cgra_noc__msg[197-:5], recv_from_inter_cgra_noc__msg[208], recv_from_inter_cgra_noc__msg[207], recv_from_inter_cgra_noc__msg[206], recv_from_inter_cgra_noc__msg[205], recv_from_inter_cgra_noc__msg[204], recv_from_inter_cgra_noc__msg[203], 9'h000, recv_from_inter_cgra_noc__msg[179-:180]};
			end
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_LEAF_COUNTER_COMPLETE))
				recv_from_inter_cgra_noc__rdy = 1'd1;
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD)) begin
				recv_from_inter_cgra_noc__rdy = global_reduce_unit__recv_data__rdy;
				global_reduce_unit__recv_data__val = 1'd1;
				global_reduce_unit__recv_data__msg = recv_from_inter_cgra_noc__msg;
			end
			else if (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_COUNT)) begin
				recv_from_inter_cgra_noc__rdy = global_reduce_unit__recv_count__rdy;
				global_reduce_unit__recv_count__val = 1'd1;
				global_reduce_unit__recv_count__msg = recv_from_inter_cgra_noc__msg;
			end
			else if ((((((((((((((((((((((recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG)) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONST))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_START_ADDR))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_STRIDE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_END_ADDR))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_PAUSE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_PRESERVE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_RECORD_PHI_ADDR))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_from_inter_cgra_noc__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP))) begin
				recv_from_inter_cgra_noc__rdy = send_to_ctrl_ring_pkt__rdy;
				send_to_ctrl_ring_pkt__val = recv_from_inter_cgra_noc__val;
				send_to_ctrl_ring_pkt__msg = {recv_from_inter_cgra_noc__msg[202-:5], recv_from_inter_cgra_noc__msg[197-:5], recv_from_inter_cgra_noc__msg[208], recv_from_inter_cgra_noc__msg[207], recv_from_inter_cgra_noc__msg[206], recv_from_inter_cgra_noc__msg[205], recv_from_inter_cgra_noc__msg[204], recv_from_inter_cgra_noc__msg[203], 9'h000, recv_from_inter_cgra_noc__msg[179-:180]};
			end
		end
	end
	always @(*) begin : update_sending_to_noc_msg
		if (_sv2v_0)
			;
		send_to_inter_cgra_noc__val = crossbar__send__val[1'd0+:1];
		crossbar__send__rdy[1'd0+:1] = send_to_inter_cgra_noc__rdy;
		send_to_inter_cgra_noc__msg = crossbar__send__msg[(1'd0 * 210) + 208-:209];
		if ((crossbar__send__msg[(1'd0 * 210) + 179-:6] == sv2v_cast_6(__const__CMD_LOAD_REQUEST)) | (crossbar__send__msg[(1'd0 * 210) + 179-:6] == sv2v_cast_6(__const__CMD_STORE_REQUEST))) begin
			send_to_inter_cgra_noc__msg[207] = addr_dst_id;
			send_to_inter_cgra_noc__msg[204] = idTo2d_x_lut[addr_dst_id];
			send_to_inter_cgra_noc__msg[203] = idTo2d_y_lut[addr_dst_id];
		end
	end
	assign recv_from_tile_load_request_pkt_queue__clk = clk;
	assign recv_from_tile_load_request_pkt_queue__reset = reset;
	assign recv_from_tile_load_response_pkt_queue__clk = clk;
	assign recv_from_tile_load_response_pkt_queue__reset = reset;
	assign recv_from_tile_store_request_pkt_queue__clk = clk;
	assign recv_from_tile_store_request_pkt_queue__reset = reset;
	assign send_to_mem_load_request_queue__clk = clk;
	assign send_to_mem_load_request_queue__reset = reset;
	assign send_to_tile_load_response_queue__clk = clk;
	assign send_to_tile_load_response_queue__reset = reset;
	assign send_to_mem_store_request_queue__clk = clk;
	assign send_to_mem_store_request_queue__reset = reset;
	assign crossbar__clk = clk;
	assign crossbar__reset = reset;
	assign recv_from_cpu_pkt_queue__clk = clk;
	assign recv_from_cpu_pkt_queue__reset = reset;
	assign send_to_cpu_pkt_queue__clk = clk;
	assign send_to_cpu_pkt_queue__reset = reset;
	assign global_reduce_unit__clk = clk;
	assign global_reduce_unit__reset = reset;
	assign addr2controller_lut[0] = 1'd0;
	assign idTo2d_x_lut[0] = 1'd0;
	assign idTo2d_y_lut[0] = 1'd0;
	assign recv_from_tile_load_request_pkt_queue__recv__msg = recv_from_tile_load_request_pkt__msg;
	assign recv_from_tile_load_request_pkt__rdy = recv_from_tile_load_request_pkt_queue__recv__rdy;
	assign recv_from_tile_load_request_pkt_queue__recv__val = recv_from_tile_load_request_pkt__val;
	assign recv_from_tile_load_response_pkt_queue__recv__msg = recv_from_tile_load_response_pkt__msg;
	assign recv_from_tile_load_response_pkt__rdy = recv_from_tile_load_response_pkt_queue__recv__rdy;
	assign recv_from_tile_load_response_pkt_queue__recv__val = recv_from_tile_load_response_pkt__val;
	assign recv_from_tile_store_request_pkt_queue__recv__msg = recv_from_tile_store_request_pkt__msg;
	assign recv_from_tile_store_request_pkt__rdy = recv_from_tile_store_request_pkt_queue__recv__rdy;
	assign recv_from_tile_store_request_pkt_queue__recv__val = recv_from_tile_store_request_pkt__val;
	assign send_to_mem_load_request__msg = send_to_mem_load_request_queue__send__msg;
	assign send_to_mem_load_request_queue__send__rdy = send_to_mem_load_request__rdy;
	assign send_to_mem_load_request__val = send_to_mem_load_request_queue__send__val;
	assign send_to_tile_load_response__msg = send_to_tile_load_response_queue__send__msg;
	assign send_to_tile_load_response_queue__send__rdy = send_to_tile_load_response__rdy;
	assign send_to_tile_load_response__val = send_to_tile_load_response_queue__send__val;
	assign send_to_mem_store_request__msg = send_to_mem_store_request_queue__send__msg;
	assign send_to_mem_store_request_queue__send__rdy = send_to_mem_store_request__rdy;
	assign send_to_mem_store_request__val = send_to_mem_store_request_queue__send__val;
	assign recv_from_cpu_pkt_queue__recv__msg = recv_from_cpu_pkt__msg;
	assign recv_from_cpu_pkt__rdy = recv_from_cpu_pkt_queue__recv__rdy;
	assign recv_from_cpu_pkt_queue__recv__val = recv_from_cpu_pkt__val;
	assign send_to_cpu_pkt__msg = send_to_cpu_pkt_queue__send__msg;
	assign send_to_cpu_pkt_queue__send__rdy = send_to_cpu_pkt__rdy;
	assign send_to_cpu_pkt__val = send_to_cpu_pkt_queue__send__val;
	initial _sv2v_0 = 0;
endmodule
module Counter__Type_Bits2__reset_value_2 (
	clk,
	count,
	decr,
	incr,
	load,
	load_value,
	reset
);
	input wire [0:0] clk;
	output reg [1:0] count;
	input wire [0:0] decr;
	input wire [0:0] incr;
	input wire [0:0] load;
	input wire [1:0] load_value;
	input wire [0:0] reset;
	localparam [1:0] __const__reset_value_at_up_count = 2'd2;
	always @(posedge clk) begin : up_count
		if (reset)
			count <= __const__reset_value_at_up_count;
		else if (load)
			count <= load_value;
		else if (incr & ~decr)
			count <= count + 2'd1;
		else if (~incr & decr)
			count <= count - 2'd1;
	end
endmodule
module RecvRTL2CreditSendRTL__1262563752d17653 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__en,
	send__msg,
	send__yum
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output reg [0:0] send__en;
	output wire [204:0] send__msg;
	input wire [1:0] send__yum;
	localparam [1:0] __const__vc_at_up_credit_send = 2'd2;
	localparam [1:0] __const__vc_at_up_counter_decr = 2'd2;
	wire [0:0] credit__clk [0:1];
	wire [1:0] credit__count [0:1];
	reg [0:0] credit__decr [0:1];
	wire [0:0] credit__incr [0:1];
	wire [0:0] credit__load [0:1];
	wire [1:0] credit__load_value [0:1];
	wire [0:0] credit__reset [0:1];
	Counter__Type_Bits2__reset_value_2 credit__0(
		.clk(credit__clk[0]),
		.count(credit__count[0]),
		.decr(credit__decr[0]),
		.incr(credit__incr[0]),
		.load(credit__load[0]),
		.load_value(credit__load_value[0]),
		.reset(credit__reset[0])
	);
	Counter__Type_Bits2__reset_value_2 credit__1(
		.clk(credit__clk[1]),
		.count(credit__count[1]),
		.decr(credit__decr[1]),
		.incr(credit__incr[1]),
		.load(credit__load[1]),
		.load_value(credit__load_value[1]),
		.reset(credit__reset[1])
	);
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_counter_decr
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_counter_decr; i = i + 1'd1)
				credit__decr[sv2v_cast_1(i)] = send__en & (sv2v_cast_1(i) == send__msg[180]);
		end
	end
	always @(*) begin : up_credit_send
		if (_sv2v_0)
			;
		send__en = 1'd0;
		recv__rdy = 1'd0;
		if (recv__val) begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_credit_send; i = i + 1'd1)
				if ((sv2v_cast_1(i) == recv__msg[180]) & (credit__count[sv2v_cast_1(i)] > 2'd0)) begin
					send__en = 1'd1;
					recv__rdy = 1'd1;
				end
		end
	end
	assign credit__clk[0] = clk;
	assign credit__reset[0] = reset;
	assign credit__clk[1] = clk;
	assign credit__reset[1] = reset;
	assign send__msg = recv__msg;
	assign credit__incr[0] = send__yum[1+:1];
	assign credit__load[0] = 1'd0;
	assign credit__load_value[0] = 2'd0;
	assign credit__incr[1] = send__yum[0+:1];
	assign credit__load[1] = 1'd0;
	assign credit__load_value[1] = 2'd0;
	initial _sv2v_0 = 0;
endmodule
module InputUnitCreditRTL__47e21ee2ab5f5af2 (
	clk,
	reset,
	recv__en,
	recv__msg,
	recv__yum,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [0:0] recv__en;
	input wire [204:0] recv__msg;
	output reg [1:0] recv__yum;
	output wire [409:0] send__msg;
	input wire [1:0] send__rdy;
	output wire [1:0] send__val;
	localparam [0:0] __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_0_ = 1'd0;
	localparam [0:0] __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_1_ = 1'd1;
	localparam [1:0] __const__vc_at_up_enq = 2'd2;
	wire [0:0] buffers__clk [0:1];
	wire [1:0] buffers__count [0:1];
	wire [0:0] buffers__reset [0:1];
	wire [204:0] buffers__recv__msg [0:1];
	wire [0:0] buffers__recv__rdy [0:1];
	reg [0:0] buffers__recv__val [0:1];
	wire [204:0] buffers__send__msg [0:1];
	wire [0:0] buffers__send__rdy [0:1];
	wire [0:0] buffers__send__val [0:1];
	NormalQueueRTL__0a29fdf63eb28e40 buffers__0(
		.clk(buffers__clk[0]),
		.count(buffers__count[0]),
		.reset(buffers__reset[0]),
		.recv__msg(buffers__recv__msg[0]),
		.recv__rdy(buffers__recv__rdy[0]),
		.recv__val(buffers__recv__val[0]),
		.send__msg(buffers__send__msg[0]),
		.send__rdy(buffers__send__rdy[0]),
		.send__val(buffers__send__val[0])
	);
	NormalQueueRTL__0a29fdf63eb28e40 buffers__1(
		.clk(buffers__clk[1]),
		.count(buffers__count[1]),
		.reset(buffers__reset[1]),
		.recv__msg(buffers__recv__msg[1]),
		.recv__rdy(buffers__recv__rdy[1]),
		.recv__val(buffers__recv__val[1]),
		.send__msg(buffers__send__msg[1]),
		.send__rdy(buffers__send__rdy[1]),
		.send__val(buffers__send__val[1])
	);
	always @(*) begin : _lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_0_
		if (_sv2v_0)
			;
		recv__yum[(1 - 1'd0) + 0+:1] = send__val[1 - __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_0_+:1] & send__rdy[1 - __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_0_+:1];
	end
	always @(*) begin : _lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_1_
		if (_sv2v_0)
			;
		recv__yum[(1 - 1'd1) + 0+:1] = send__val[1 - __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_1_+:1] & send__rdy[1 - __const__i_at__lambda__s_ctrl_ring_routers_0__input_units_0__recv_yum_1_+:1];
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_enq
		if (_sv2v_0)
			;
		if (recv__en) begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_enq; i = i + 1'd1)
				buffers__recv__val[sv2v_cast_1(i)] = recv__msg[180] == sv2v_cast_1(i);
		end
		else begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_enq; i = i + 1'd1)
				buffers__recv__val[sv2v_cast_1(i)] = 1'd0;
		end
	end
	assign buffers__clk[0] = clk;
	assign buffers__reset[0] = reset;
	assign buffers__clk[1] = clk;
	assign buffers__reset[1] = reset;
	assign buffers__recv__msg[0] = recv__msg;
	assign send__msg[205+:205] = buffers__send__msg[0];
	assign buffers__send__rdy[0] = send__rdy[1+:1];
	assign send__val[1+:1] = buffers__send__val[0];
	assign buffers__recv__msg[1] = recv__msg;
	assign send__msg[0+:205] = buffers__send__msg[1];
	assign buffers__send__rdy[1] = send__rdy[0+:1];
	assign send__val[0+:1] = buffers__send__val[1];
	initial _sv2v_0 = 0;
endmodule
module OutputUnitCreditRTL__1262563752d17653 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__en,
	send__msg,
	send__yum
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output reg [0:0] send__en;
	output wire [204:0] send__msg;
	input wire [1:0] send__yum;
	localparam [1:0] __const__vc_at_up_credit_send = 2'd2;
	localparam [1:0] __const__vc_at_up_counter_decr = 2'd2;
	wire [0:0] credit__clk [0:1];
	wire [1:0] credit__count [0:1];
	reg [0:0] credit__decr [0:1];
	wire [0:0] credit__incr [0:1];
	wire [0:0] credit__load [0:1];
	wire [1:0] credit__load_value [0:1];
	wire [0:0] credit__reset [0:1];
	Counter__Type_Bits2__reset_value_2 credit__0(
		.clk(credit__clk[0]),
		.count(credit__count[0]),
		.decr(credit__decr[0]),
		.incr(credit__incr[0]),
		.load(credit__load[0]),
		.load_value(credit__load_value[0]),
		.reset(credit__reset[0])
	);
	Counter__Type_Bits2__reset_value_2 credit__1(
		.clk(credit__clk[1]),
		.count(credit__count[1]),
		.decr(credit__decr[1]),
		.incr(credit__incr[1]),
		.load(credit__load[1]),
		.load_value(credit__load_value[1]),
		.reset(credit__reset[1])
	);
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_counter_decr
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_counter_decr; i = i + 1'd1)
				credit__decr[sv2v_cast_1(i)] = send__en & (sv2v_cast_1(i) == send__msg[180]);
		end
	end
	always @(*) begin : up_credit_send
		if (_sv2v_0)
			;
		send__en = 1'd0;
		recv__rdy = 1'd0;
		if (recv__val) begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_credit_send; i = i + 1'd1)
				if ((sv2v_cast_1(i) == recv__msg[180]) & (credit__count[sv2v_cast_1(i)] > 2'd0)) begin
					send__en = 1'd1;
					recv__rdy = 1'd1;
				end
		end
	end
	assign credit__clk[0] = clk;
	assign credit__reset[0] = reset;
	assign credit__clk[1] = clk;
	assign credit__reset[1] = reset;
	assign send__msg = recv__msg;
	assign credit__incr[0] = send__yum[1+:1];
	assign credit__load[0] = 1'd0;
	assign credit__load_value[0] = 2'd0;
	assign credit__incr[1] = send__yum[0+:1];
	assign credit__load[1] = 1'd0;
	assign credit__load_value[1] = 2'd0;
	initial _sv2v_0 = 0;
endmodule
module RingRouteUnitRTL__61fda7787f79e8c9 (
	clk,
	pos,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [4:0] pos;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output reg [614:0] send__msg;
	input wire [2:0] send__rdy;
	output reg [2:0] send__val;
	localparam [1:0] __const__SELF = 2'd2;
	localparam [0:0] __const__LEFT = 1'd0;
	localparam [0:0] __const__RIGHT = 1'd1;
	reg [4:0] left_dist;
	reg [1:0] out_dir;
	reg [4:0] right_dist;
	reg [204:0] send_msg_wire;
	wire [2:0] send_rdy;
	always @(*) begin : up_left_right_dist
		if (_sv2v_0)
			;
		if (recv__msg[199-:5] < pos) begin
			left_dist = pos - recv__msg[199-:5];
			right_dist = ((5'd16 - pos) + recv__msg[199-:5]) + 5'd1;
		end
		else begin
			left_dist = ((5'd1 + 5'd16) + pos) - recv__msg[199-:5];
			right_dist = recv__msg[199-:5] - pos;
		end
	end
	always @(*) begin : up_ru_recv_rdy
		if (_sv2v_0)
			;
		recv__rdy = send_rdy[out_dir];
	end
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : up_ru_routing
		if (_sv2v_0)
			;
		out_dir = 2'd0;
		send_msg_wire = recv__msg;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < 2'd3; i = i + 1'd1)
				begin
					send__val[2 - sv2v_cast_2(i)+:1] = 1'd0;
					send__msg[(2 - sv2v_cast_2(i)) * 205+:205] = recv__msg;
				end
		end
		if (recv__val) begin
			if (pos == recv__msg[199-:5])
				out_dir = __const__SELF;
			else if (left_dist < right_dist)
				out_dir = sv2v_cast_2(__const__LEFT);
			else
				out_dir = sv2v_cast_2(__const__RIGHT);
			if ((pos == 5'd16) & (out_dir == sv2v_cast_2(__const__RIGHT)))
				send_msg_wire[180] = 1'd1;
			else if ((pos == 5'd0) & (out_dir == sv2v_cast_2(__const__LEFT)))
				send_msg_wire[180] = 1'd1;
			send__val[2 - out_dir+:1] = 1'd1;
			send__msg[(2 - out_dir) * 205+:205] = send_msg_wire;
		end
	end
	assign send_rdy[0:0] = send__rdy[2+:1];
	assign send_rdy[1:1] = send__rdy[1+:1];
	assign send_rdy[2:2] = send__rdy[0+:1];
	initial _sv2v_0 = 0;
endmodule
module Mux__9d7941d6c19290e0 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [1229:0] in_;
	output reg [204:0] out;
	input wire [0:0] reset;
	input wire [2:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(5 - sel) * 205+:205];
	end
	initial _sv2v_0 = 0;
endmodule
module SwitchUnitRTL__b52261cb4d2f3ba2 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [1229:0] recv__msg;
	output reg [5:0] recv__rdy;
	input wire [5:0] recv__val;
	output wire [204:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [2:0] __const__num_inports_at_up_get_en = 3'd6;
	wire [0:0] arbiter__clk;
	wire [0:0] arbiter__en;
	wire [5:0] arbiter__grants;
	wire [5:0] arbiter__reqs;
	wire [0:0] arbiter__reset;
	RoundRobinArbiterEn__nreqs_6 arbiter(
		.clk(arbiter__clk),
		.en(arbiter__en),
		.grants(arbiter__grants),
		.reqs(arbiter__reqs),
		.reset(arbiter__reset)
	);
	wire [0:0] encoder__clk;
	wire [5:0] encoder__in_;
	wire [2:0] encoder__out;
	wire [0:0] encoder__reset;
	Encoder__in_nbits_6__out_nbits_3 encoder(
		.clk(encoder__clk),
		.in_(encoder__in_),
		.out(encoder__out),
		.reset(encoder__reset)
	);
	wire [0:0] mux__clk;
	wire [1229:0] mux__in_;
	wire [204:0] mux__out;
	wire [0:0] mux__reset;
	wire [2:0] mux__sel;
	Mux__9d7941d6c19290e0 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : up_get_en
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_up_get_en; i = i + 1'd1)
				recv__rdy[5 - sv2v_cast_3(i)+:1] = send__rdy & (mux__sel == sv2v_cast_3(i));
		end
	end
	always @(*) begin : up_send_val
		if (_sv2v_0)
			;
		send__val = arbiter__grants > 6'd0;
	end
	assign arbiter__clk = clk;
	assign arbiter__reset = reset;
	assign arbiter__en = 1'd1;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign send__msg = mux__out;
	assign encoder__clk = clk;
	assign encoder__reset = reset;
	assign encoder__in_ = arbiter__grants;
	assign mux__sel = encoder__out;
	assign arbiter__reqs[0:0] = recv__val[5+:1];
	assign mux__in_[1025+:205] = recv__msg[1025+:205];
	assign arbiter__reqs[1:1] = recv__val[4+:1];
	assign mux__in_[820+:205] = recv__msg[820+:205];
	assign arbiter__reqs[2:2] = recv__val[3+:1];
	assign mux__in_[615+:205] = recv__msg[615+:205];
	assign arbiter__reqs[3:3] = recv__val[2+:1];
	assign mux__in_[410+:205] = recv__msg[410+:205];
	assign arbiter__reqs[4:4] = recv__val[1+:1];
	assign mux__in_[205+:205] = recv__msg[205+:205];
	assign arbiter__reqs[5:5] = recv__val[0+:1];
	assign mux__in_[0+:205] = recv__msg[0+:205];
	initial _sv2v_0 = 0;
endmodule
module RingRouterRTL__2ef3c3d33e289860 (
	clk,
	pos,
	reset,
	recv__en,
	recv__msg,
	recv__yum,
	send__en,
	send__msg,
	send__yum
);
	input wire [0:0] clk;
	input wire [4:0] pos;
	input wire [0:0] reset;
	input wire [2:0] recv__en;
	input wire [614:0] recv__msg;
	output wire [5:0] recv__yum;
	output wire [2:0] send__en;
	output wire [614:0] send__msg;
	input wire [5:0] send__yum;
	wire [0:0] input_units__clk [0:2];
	wire [0:0] input_units__reset [0:2];
	wire [0:0] input_units__recv__en [0:2];
	wire [204:0] input_units__recv__msg [0:2];
	wire [1:0] input_units__recv__yum [0:2];
	wire [409:0] input_units__send__msg [0:2];
	wire [1:0] input_units__send__rdy [0:2];
	wire [1:0] input_units__send__val [0:2];
	InputUnitCreditRTL__47e21ee2ab5f5af2 input_units__0(
		.clk(input_units__clk[0]),
		.reset(input_units__reset[0]),
		.recv__en(input_units__recv__en[0]),
		.recv__msg(input_units__recv__msg[0]),
		.recv__yum(input_units__recv__yum[0]),
		.send__msg(input_units__send__msg[0]),
		.send__rdy(input_units__send__rdy[0]),
		.send__val(input_units__send__val[0])
	);
	InputUnitCreditRTL__47e21ee2ab5f5af2 input_units__1(
		.clk(input_units__clk[1]),
		.reset(input_units__reset[1]),
		.recv__en(input_units__recv__en[1]),
		.recv__msg(input_units__recv__msg[1]),
		.recv__yum(input_units__recv__yum[1]),
		.send__msg(input_units__send__msg[1]),
		.send__rdy(input_units__send__rdy[1]),
		.send__val(input_units__send__val[1])
	);
	InputUnitCreditRTL__47e21ee2ab5f5af2 input_units__2(
		.clk(input_units__clk[2]),
		.reset(input_units__reset[2]),
		.recv__en(input_units__recv__en[2]),
		.recv__msg(input_units__recv__msg[2]),
		.recv__yum(input_units__recv__yum[2]),
		.send__msg(input_units__send__msg[2]),
		.send__rdy(input_units__send__rdy[2]),
		.send__val(input_units__send__val[2])
	);
	wire [0:0] output_units__clk [0:2];
	wire [0:0] output_units__reset [0:2];
	wire [204:0] output_units__recv__msg [0:2];
	wire [0:0] output_units__recv__rdy [0:2];
	wire [0:0] output_units__recv__val [0:2];
	wire [0:0] output_units__send__en [0:2];
	wire [204:0] output_units__send__msg [0:2];
	wire [1:0] output_units__send__yum [0:2];
	OutputUnitCreditRTL__1262563752d17653 output_units__0(
		.clk(output_units__clk[0]),
		.reset(output_units__reset[0]),
		.recv__msg(output_units__recv__msg[0]),
		.recv__rdy(output_units__recv__rdy[0]),
		.recv__val(output_units__recv__val[0]),
		.send__en(output_units__send__en[0]),
		.send__msg(output_units__send__msg[0]),
		.send__yum(output_units__send__yum[0])
	);
	OutputUnitCreditRTL__1262563752d17653 output_units__1(
		.clk(output_units__clk[1]),
		.reset(output_units__reset[1]),
		.recv__msg(output_units__recv__msg[1]),
		.recv__rdy(output_units__recv__rdy[1]),
		.recv__val(output_units__recv__val[1]),
		.send__en(output_units__send__en[1]),
		.send__msg(output_units__send__msg[1]),
		.send__yum(output_units__send__yum[1])
	);
	OutputUnitCreditRTL__1262563752d17653 output_units__2(
		.clk(output_units__clk[2]),
		.reset(output_units__reset[2]),
		.recv__msg(output_units__recv__msg[2]),
		.recv__rdy(output_units__recv__rdy[2]),
		.recv__val(output_units__recv__val[2]),
		.send__en(output_units__send__en[2]),
		.send__msg(output_units__send__msg[2]),
		.send__yum(output_units__send__yum[2])
	);
	wire [0:0] route_units__clk [0:5];
	wire [4:0] route_units__pos [0:5];
	wire [0:0] route_units__reset [0:5];
	wire [204:0] route_units__recv__msg [0:5];
	wire [0:0] route_units__recv__rdy [0:5];
	wire [0:0] route_units__recv__val [0:5];
	wire [614:0] route_units__send__msg [0:5];
	wire [2:0] route_units__send__rdy [0:5];
	wire [2:0] route_units__send__val [0:5];
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__0(
		.clk(route_units__clk[0]),
		.pos(route_units__pos[0]),
		.reset(route_units__reset[0]),
		.recv__msg(route_units__recv__msg[0]),
		.recv__rdy(route_units__recv__rdy[0]),
		.recv__val(route_units__recv__val[0]),
		.send__msg(route_units__send__msg[0]),
		.send__rdy(route_units__send__rdy[0]),
		.send__val(route_units__send__val[0])
	);
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__1(
		.clk(route_units__clk[1]),
		.pos(route_units__pos[1]),
		.reset(route_units__reset[1]),
		.recv__msg(route_units__recv__msg[1]),
		.recv__rdy(route_units__recv__rdy[1]),
		.recv__val(route_units__recv__val[1]),
		.send__msg(route_units__send__msg[1]),
		.send__rdy(route_units__send__rdy[1]),
		.send__val(route_units__send__val[1])
	);
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__2(
		.clk(route_units__clk[2]),
		.pos(route_units__pos[2]),
		.reset(route_units__reset[2]),
		.recv__msg(route_units__recv__msg[2]),
		.recv__rdy(route_units__recv__rdy[2]),
		.recv__val(route_units__recv__val[2]),
		.send__msg(route_units__send__msg[2]),
		.send__rdy(route_units__send__rdy[2]),
		.send__val(route_units__send__val[2])
	);
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__3(
		.clk(route_units__clk[3]),
		.pos(route_units__pos[3]),
		.reset(route_units__reset[3]),
		.recv__msg(route_units__recv__msg[3]),
		.recv__rdy(route_units__recv__rdy[3]),
		.recv__val(route_units__recv__val[3]),
		.send__msg(route_units__send__msg[3]),
		.send__rdy(route_units__send__rdy[3]),
		.send__val(route_units__send__val[3])
	);
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__4(
		.clk(route_units__clk[4]),
		.pos(route_units__pos[4]),
		.reset(route_units__reset[4]),
		.recv__msg(route_units__recv__msg[4]),
		.recv__rdy(route_units__recv__rdy[4]),
		.recv__val(route_units__recv__val[4]),
		.send__msg(route_units__send__msg[4]),
		.send__rdy(route_units__send__rdy[4]),
		.send__val(route_units__send__val[4])
	);
	RingRouteUnitRTL__61fda7787f79e8c9 route_units__5(
		.clk(route_units__clk[5]),
		.pos(route_units__pos[5]),
		.reset(route_units__reset[5]),
		.recv__msg(route_units__recv__msg[5]),
		.recv__rdy(route_units__recv__rdy[5]),
		.recv__val(route_units__recv__val[5]),
		.send__msg(route_units__send__msg[5]),
		.send__rdy(route_units__send__rdy[5]),
		.send__val(route_units__send__val[5])
	);
	wire [0:0] switch_units__clk [0:2];
	wire [0:0] switch_units__reset [0:2];
	wire [1229:0] switch_units__recv__msg [0:2];
	wire [5:0] switch_units__recv__rdy [0:2];
	wire [5:0] switch_units__recv__val [0:2];
	wire [204:0] switch_units__send__msg [0:2];
	wire [0:0] switch_units__send__rdy [0:2];
	wire [0:0] switch_units__send__val [0:2];
	SwitchUnitRTL__b52261cb4d2f3ba2 switch_units__0(
		.clk(switch_units__clk[0]),
		.reset(switch_units__reset[0]),
		.recv__msg(switch_units__recv__msg[0]),
		.recv__rdy(switch_units__recv__rdy[0]),
		.recv__val(switch_units__recv__val[0]),
		.send__msg(switch_units__send__msg[0]),
		.send__rdy(switch_units__send__rdy[0]),
		.send__val(switch_units__send__val[0])
	);
	SwitchUnitRTL__b52261cb4d2f3ba2 switch_units__1(
		.clk(switch_units__clk[1]),
		.reset(switch_units__reset[1]),
		.recv__msg(switch_units__recv__msg[1]),
		.recv__rdy(switch_units__recv__rdy[1]),
		.recv__val(switch_units__recv__val[1]),
		.send__msg(switch_units__send__msg[1]),
		.send__rdy(switch_units__send__rdy[1]),
		.send__val(switch_units__send__val[1])
	);
	SwitchUnitRTL__b52261cb4d2f3ba2 switch_units__2(
		.clk(switch_units__clk[2]),
		.reset(switch_units__reset[2]),
		.recv__msg(switch_units__recv__msg[2]),
		.recv__rdy(switch_units__recv__rdy[2]),
		.recv__val(switch_units__recv__val[2]),
		.send__msg(switch_units__send__msg[2]),
		.send__rdy(switch_units__send__rdy[2]),
		.send__val(switch_units__send__val[2])
	);
	assign input_units__clk[0] = clk;
	assign input_units__reset[0] = reset;
	assign input_units__clk[1] = clk;
	assign input_units__reset[1] = reset;
	assign input_units__clk[2] = clk;
	assign input_units__reset[2] = reset;
	assign route_units__clk[0] = clk;
	assign route_units__reset[0] = reset;
	assign route_units__clk[1] = clk;
	assign route_units__reset[1] = reset;
	assign route_units__clk[2] = clk;
	assign route_units__reset[2] = reset;
	assign route_units__clk[3] = clk;
	assign route_units__reset[3] = reset;
	assign route_units__clk[4] = clk;
	assign route_units__reset[4] = reset;
	assign route_units__clk[5] = clk;
	assign route_units__reset[5] = reset;
	assign switch_units__clk[0] = clk;
	assign switch_units__reset[0] = reset;
	assign switch_units__clk[1] = clk;
	assign switch_units__reset[1] = reset;
	assign switch_units__clk[2] = clk;
	assign switch_units__reset[2] = reset;
	assign output_units__clk[0] = clk;
	assign output_units__reset[0] = reset;
	assign output_units__clk[1] = clk;
	assign output_units__reset[1] = reset;
	assign output_units__clk[2] = clk;
	assign output_units__reset[2] = reset;
	assign input_units__recv__en[0] = recv__en[2+:1];
	assign input_units__recv__msg[0] = recv__msg[410+:205];
	assign recv__yum[5+:1] = input_units__recv__yum[0][1+:1];
	assign recv__yum[4+:1] = input_units__recv__yum[0][0+:1];
	assign route_units__recv__msg[0] = input_units__send__msg[0][205+:205];
	assign input_units__send__rdy[0][1+:1] = route_units__recv__rdy[0];
	assign route_units__recv__val[0] = input_units__send__val[0][1+:1];
	assign route_units__pos[0] = pos;
	assign route_units__recv__msg[1] = input_units__send__msg[0][0+:205];
	assign input_units__send__rdy[0][0+:1] = route_units__recv__rdy[1];
	assign route_units__recv__val[1] = input_units__send__val[0][0+:1];
	assign route_units__pos[1] = pos;
	assign input_units__recv__en[1] = recv__en[1+:1];
	assign input_units__recv__msg[1] = recv__msg[205+:205];
	assign recv__yum[3+:1] = input_units__recv__yum[1][1+:1];
	assign recv__yum[2+:1] = input_units__recv__yum[1][0+:1];
	assign route_units__recv__msg[2] = input_units__send__msg[1][205+:205];
	assign input_units__send__rdy[1][1+:1] = route_units__recv__rdy[2];
	assign route_units__recv__val[2] = input_units__send__val[1][1+:1];
	assign route_units__pos[2] = pos;
	assign route_units__recv__msg[3] = input_units__send__msg[1][0+:205];
	assign input_units__send__rdy[1][0+:1] = route_units__recv__rdy[3];
	assign route_units__recv__val[3] = input_units__send__val[1][0+:1];
	assign route_units__pos[3] = pos;
	assign input_units__recv__en[2] = recv__en[0+:1];
	assign input_units__recv__msg[2] = recv__msg[0+:205];
	assign recv__yum[1+:1] = input_units__recv__yum[2][1+:1];
	assign recv__yum[0+:1] = input_units__recv__yum[2][0+:1];
	assign route_units__recv__msg[4] = input_units__send__msg[2][205+:205];
	assign input_units__send__rdy[2][1+:1] = route_units__recv__rdy[4];
	assign route_units__recv__val[4] = input_units__send__val[2][1+:1];
	assign route_units__pos[4] = pos;
	assign route_units__recv__msg[5] = input_units__send__msg[2][0+:205];
	assign input_units__send__rdy[2][0+:1] = route_units__recv__rdy[5];
	assign route_units__recv__val[5] = input_units__send__val[2][0+:1];
	assign route_units__pos[5] = pos;
	assign switch_units__recv__msg[0][1025+:205] = route_units__send__msg[0][410+:205];
	assign route_units__send__rdy[0][2+:1] = switch_units__recv__rdy[0][5+:1];
	assign switch_units__recv__val[0][5+:1] = route_units__send__val[0][2+:1];
	assign switch_units__recv__msg[1][1025+:205] = route_units__send__msg[0][205+:205];
	assign route_units__send__rdy[0][1+:1] = switch_units__recv__rdy[1][5+:1];
	assign switch_units__recv__val[1][5+:1] = route_units__send__val[0][1+:1];
	assign switch_units__recv__msg[2][1025+:205] = route_units__send__msg[0][0+:205];
	assign route_units__send__rdy[0][0+:1] = switch_units__recv__rdy[2][5+:1];
	assign switch_units__recv__val[2][5+:1] = route_units__send__val[0][0+:1];
	assign switch_units__recv__msg[0][820+:205] = route_units__send__msg[1][410+:205];
	assign route_units__send__rdy[1][2+:1] = switch_units__recv__rdy[0][4+:1];
	assign switch_units__recv__val[0][4+:1] = route_units__send__val[1][2+:1];
	assign switch_units__recv__msg[1][820+:205] = route_units__send__msg[1][205+:205];
	assign route_units__send__rdy[1][1+:1] = switch_units__recv__rdy[1][4+:1];
	assign switch_units__recv__val[1][4+:1] = route_units__send__val[1][1+:1];
	assign switch_units__recv__msg[2][820+:205] = route_units__send__msg[1][0+:205];
	assign route_units__send__rdy[1][0+:1] = switch_units__recv__rdy[2][4+:1];
	assign switch_units__recv__val[2][4+:1] = route_units__send__val[1][0+:1];
	assign switch_units__recv__msg[0][615+:205] = route_units__send__msg[2][410+:205];
	assign route_units__send__rdy[2][2+:1] = switch_units__recv__rdy[0][3+:1];
	assign switch_units__recv__val[0][3+:1] = route_units__send__val[2][2+:1];
	assign switch_units__recv__msg[1][615+:205] = route_units__send__msg[2][205+:205];
	assign route_units__send__rdy[2][1+:1] = switch_units__recv__rdy[1][3+:1];
	assign switch_units__recv__val[1][3+:1] = route_units__send__val[2][1+:1];
	assign switch_units__recv__msg[2][615+:205] = route_units__send__msg[2][0+:205];
	assign route_units__send__rdy[2][0+:1] = switch_units__recv__rdy[2][3+:1];
	assign switch_units__recv__val[2][3+:1] = route_units__send__val[2][0+:1];
	assign switch_units__recv__msg[0][410+:205] = route_units__send__msg[3][410+:205];
	assign route_units__send__rdy[3][2+:1] = switch_units__recv__rdy[0][2+:1];
	assign switch_units__recv__val[0][2+:1] = route_units__send__val[3][2+:1];
	assign switch_units__recv__msg[1][410+:205] = route_units__send__msg[3][205+:205];
	assign route_units__send__rdy[3][1+:1] = switch_units__recv__rdy[1][2+:1];
	assign switch_units__recv__val[1][2+:1] = route_units__send__val[3][1+:1];
	assign switch_units__recv__msg[2][410+:205] = route_units__send__msg[3][0+:205];
	assign route_units__send__rdy[3][0+:1] = switch_units__recv__rdy[2][2+:1];
	assign switch_units__recv__val[2][2+:1] = route_units__send__val[3][0+:1];
	assign switch_units__recv__msg[0][205+:205] = route_units__send__msg[4][410+:205];
	assign route_units__send__rdy[4][2+:1] = switch_units__recv__rdy[0][1+:1];
	assign switch_units__recv__val[0][1+:1] = route_units__send__val[4][2+:1];
	assign switch_units__recv__msg[1][205+:205] = route_units__send__msg[4][205+:205];
	assign route_units__send__rdy[4][1+:1] = switch_units__recv__rdy[1][1+:1];
	assign switch_units__recv__val[1][1+:1] = route_units__send__val[4][1+:1];
	assign switch_units__recv__msg[2][205+:205] = route_units__send__msg[4][0+:205];
	assign route_units__send__rdy[4][0+:1] = switch_units__recv__rdy[2][1+:1];
	assign switch_units__recv__val[2][1+:1] = route_units__send__val[4][0+:1];
	assign switch_units__recv__msg[0][0+:205] = route_units__send__msg[5][410+:205];
	assign route_units__send__rdy[5][2+:1] = switch_units__recv__rdy[0][0+:1];
	assign switch_units__recv__val[0][0+:1] = route_units__send__val[5][2+:1];
	assign switch_units__recv__msg[1][0+:205] = route_units__send__msg[5][205+:205];
	assign route_units__send__rdy[5][1+:1] = switch_units__recv__rdy[1][0+:1];
	assign switch_units__recv__val[1][0+:1] = route_units__send__val[5][1+:1];
	assign switch_units__recv__msg[2][0+:205] = route_units__send__msg[5][0+:205];
	assign route_units__send__rdy[5][0+:1] = switch_units__recv__rdy[2][0+:1];
	assign switch_units__recv__val[2][0+:1] = route_units__send__val[5][0+:1];
	assign output_units__recv__msg[0] = switch_units__send__msg[0];
	assign switch_units__send__rdy[0] = output_units__recv__rdy[0];
	assign output_units__recv__val[0] = switch_units__send__val[0];
	assign send__en[2+:1] = output_units__send__en[0];
	assign send__msg[410+:205] = output_units__send__msg[0];
	assign output_units__send__yum[0][1+:1] = send__yum[5+:1];
	assign output_units__send__yum[0][0+:1] = send__yum[4+:1];
	assign output_units__recv__msg[1] = switch_units__send__msg[1];
	assign switch_units__send__rdy[1] = output_units__recv__rdy[1];
	assign output_units__recv__val[1] = switch_units__send__val[1];
	assign send__en[1+:1] = output_units__send__en[1];
	assign send__msg[205+:205] = output_units__send__msg[1];
	assign output_units__send__yum[1][1+:1] = send__yum[3+:1];
	assign output_units__send__yum[1][0+:1] = send__yum[2+:1];
	assign output_units__recv__msg[2] = switch_units__send__msg[2];
	assign switch_units__send__rdy[2] = output_units__recv__rdy[2];
	assign output_units__recv__val[2] = switch_units__send__val[2];
	assign send__en[0+:1] = output_units__send__en[2];
	assign send__msg[0+:205] = output_units__send__msg[2];
	assign output_units__send__yum[2][1+:1] = send__yum[1+:1];
	assign output_units__send__yum[2][0+:1] = send__yum[0+:1];
endmodule
module RegEnRst__Type_Bits2__reset_value_1 (
	clk,
	en,
	in_,
	out,
	reset
);
	input wire [0:0] clk;
	input wire [0:0] en;
	input wire [1:0] in_;
	output reg [1:0] out;
	input wire [0:0] reset;
	localparam [0:0] __const__reset_value_at_up_regenrst = 1'd1;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(posedge clk) begin : up_regenrst
		if (reset)
			out <= sv2v_cast_2(__const__reset_value_at_up_regenrst);
		else if (en)
			out <= in_;
	end
endmodule
module RoundRobinArbiterEn__nreqs_2 (
	clk,
	en,
	grants,
	reqs,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] en;
	output reg [1:0] grants;
	input wire [1:0] reqs;
	input wire [0:0] reset;
	localparam [1:0] __const__nreqs_at_comb_reqs_int = 2'd2;
	localparam [2:0] __const__nreqsX2_at_comb_reqs_int = 3'd4;
	localparam [1:0] __const__nreqs_at_comb_grants = 2'd2;
	localparam [1:0] __const__nreqs_at_comb_priority_int = 2'd2;
	localparam [2:0] __const__nreqsX2_at_comb_priority_int = 3'd4;
	localparam [2:0] __const__nreqsX2_at_comb_kills = 3'd4;
	localparam [2:0] __const__nreqsX2_at_comb_grants_int = 3'd4;
	reg [3:0] grants_int;
	reg [4:0] kills;
	reg [0:0] priority_en;
	reg [3:0] priority_int;
	reg [3:0] reqs_int;
	wire [0:0] priority_reg__clk;
	wire [0:0] priority_reg__en;
	wire [1:0] priority_reg__in_;
	wire [1:0] priority_reg__out;
	wire [0:0] priority_reg__reset;
	RegEnRst__Type_Bits2__reset_value_1 priority_reg(
		.clk(priority_reg__clk),
		.en(priority_reg__en),
		.in_(priority_reg__in_),
		.out(priority_reg__out),
		.reset(priority_reg__reset)
	);
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : comb_grants
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqs_at_comb_grants; i = i + 1'd1)
				grants[sv2v_cast_1(i)] = grants_int[sv2v_cast_2(i)] | grants_int[__const__nreqs_at_comb_grants + sv2v_cast_2(i)];
		end
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : comb_grants_int
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_grants_int; i = i + 1'd1)
				if (priority_int[sv2v_cast_2(i)])
					grants_int[sv2v_cast_2(i)] = reqs_int[sv2v_cast_2(i)];
				else
					grants_int[sv2v_cast_2(i)] = ~kills[sv2v_cast_3(i)] & reqs_int[sv2v_cast_2(i)];
		end
	end
	always @(*) begin : comb_kills
		if (_sv2v_0)
			;
		kills[3'd0] = 1'd1;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_kills; i = i + 1'd1)
				if (priority_int[sv2v_cast_2(i)])
					kills[sv2v_cast_3(i) + 3'd1] = reqs_int[sv2v_cast_2(i)];
				else
					kills[sv2v_cast_3(i) + 3'd1] = kills[sv2v_cast_3(i)] | (~kills[sv2v_cast_3(i)] & reqs_int[sv2v_cast_2(i)]);
		end
	end
	always @(*) begin : comb_priority_en
		if (_sv2v_0)
			;
		priority_en = (grants != 2'd0) & en;
	end
	always @(*) begin : comb_priority_int
		if (_sv2v_0)
			;
		priority_int[2'd1:2'd0] = priority_reg__out;
		priority_int[2'd3:__const__nreqs_at_comb_priority_int] = 2'd0;
	end
	always @(*) begin : comb_reqs_int
		if (_sv2v_0)
			;
		reqs_int[2'd1:2'd0] = reqs;
		reqs_int[2'd3:__const__nreqs_at_comb_reqs_int] = reqs;
	end
	assign priority_reg__clk = clk;
	assign priority_reg__reset = reset;
	assign priority_reg__en = priority_en;
	assign priority_reg__in_[1:1] = grants[0:0];
	assign priority_reg__in_[0:0] = grants[1:1];
	initial _sv2v_0 = 0;
endmodule
module BypassQueueCtrlRTL__num_entries_2 (
	clk,
	count,
	mux_sel,
	raddr,
	recv_rdy,
	recv_val,
	reset,
	send_rdy,
	send_val,
	waddr,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	output reg [1:0] count;
	output reg [0:0] mux_sel;
	output wire [0:0] raddr;
	output reg [0:0] recv_rdy;
	input wire [0:0] recv_val;
	input wire [0:0] reset;
	input wire [0:0] send_rdy;
	output reg [0:0] send_val;
	output wire [0:0] waddr;
	output wire [0:0] wen;
	localparam [1:0] __const__num_entries_at__lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_recv_rdy = 2'd2;
	localparam [1:0] __const__num_entries_at_up_reg = 2'd2;
	reg [0:0] head;
	reg [0:0] recv_xfer;
	reg [0:0] send_xfer;
	reg [0:0] tail;
	always @(*) begin : _lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_mux_sel
		if (_sv2v_0)
			;
		mux_sel = count == 2'd0;
	end
	always @(*) begin : _lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_recv_rdy
		if (_sv2v_0)
			;
		recv_rdy = count < __const__num_entries_at__lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_recv_rdy;
	end
	always @(*) begin : _lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_recv_xfer
		if (_sv2v_0)
			;
		recv_xfer = recv_val & recv_rdy;
	end
	always @(*) begin : _lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_send_val
		if (_sv2v_0)
			;
		send_val = (count > 2'd0) | recv_val;
	end
	always @(*) begin : _lambda__s_ctrl_ring_send_adp_0__buffers_0__ctrl_send_xfer
		if (_sv2v_0)
			;
		send_xfer = send_val & send_rdy;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(posedge clk) begin : up_reg
		if (reset) begin
			head <= 1'd0;
			tail <= 1'd0;
			count <= 2'd0;
		end
		else begin
			if (recv_xfer)
				tail <= (tail < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? tail + 1'd1 : 1'd0);
			if (send_xfer)
				head <= (head < (sv2v_cast_1(__const__num_entries_at_up_reg) - 1'd1) ? head + 1'd1 : 1'd0);
			if (recv_xfer & ~send_xfer)
				count <= count + 2'd1;
			if (~recv_xfer & send_xfer)
				count <= count - 2'd1;
		end
	end
	assign wen = recv_xfer;
	assign waddr = tail;
	assign raddr = head;
	initial _sv2v_0 = 0;
endmodule
module Mux__e54d297f085cc169 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [409:0] in_;
	output reg [204:0] out;
	input wire [0:0] reset;
	input wire [0:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(1 - sel) * 205+:205];
	end
	initial _sv2v_0 = 0;
endmodule
module BypassQueueDpathRTL__0a29fdf63eb28e40 (
	clk,
	mux_sel,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] mux_sel;
	input wire [0:0] raddr;
	input wire [204:0] recv_msg;
	input wire [0:0] reset;
	output wire [204:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] mux__clk;
	wire [409:0] mux__in_;
	wire [204:0] mux__out;
	wire [0:0] mux__reset;
	wire [0:0] mux__sel;
	Mux__e54d297f085cc169 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [204:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [204:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__6baceaad8175944a rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:205] = recv_msg;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign mux__sel = mux_sel;
	assign mux__in_[205+:205] = rf__rdata[0+:205];
	assign mux__in_[0+:205] = recv_msg;
	assign send_msg = mux__out;
endmodule
module BypassQueueRTL__0a29fdf63eb28e40 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [204:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [204:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__mux_sel;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	BypassQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.mux_sel(ctrl__mux_sel),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__mux_sel;
	wire [0:0] dpath__raddr;
	wire [204:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [204:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	BypassQueueDpathRTL__0a29fdf63eb28e40 dpath(
		.clk(dpath__clk),
		.mux_sel(dpath__mux_sel),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign dpath__mux_sel = ctrl__mux_sel;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign count = ctrl__count;
	assign dpath__recv_msg = recv__msg;
	assign send__msg = dpath__send_msg;
endmodule
module Encoder__in_nbits_2__out_nbits_1 (
	clk,
	in_,
	out,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [1:0] in_;
	output reg [0:0] out;
	input wire [0:0] reset;
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : encode
		if (_sv2v_0)
			;
		out = 1'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < 2'd2; i = i + 1'd1)
				if (in_[sv2v_cast_1(i)])
					out = sv2v_cast_1(i);
		end
	end
	initial _sv2v_0 = 0;
endmodule
module CreditRecvRTL2SendRTL__aef165d250dc3d5e (
	clk,
	reset,
	recv__en,
	recv__msg,
	recv__yum,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [0:0] recv__en;
	input wire [204:0] recv__msg;
	output reg [1:0] recv__yum;
	output reg [204:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [1:0] __const__vc_at_up_enq = 2'd2;
	localparam [1:0] __const__vc_at_up_deq_and_send = 2'd2;
	localparam [1:0] __const__vc_at_up_yummy = 2'd2;
	wire [0:0] arbiter__clk;
	wire [0:0] arbiter__en;
	wire [1:0] arbiter__grants;
	wire [1:0] arbiter__reqs;
	wire [0:0] arbiter__reset;
	RoundRobinArbiterEn__nreqs_2 arbiter(
		.clk(arbiter__clk),
		.en(arbiter__en),
		.grants(arbiter__grants),
		.reqs(arbiter__reqs),
		.reset(arbiter__reset)
	);
	wire [0:0] buffers__clk [0:1];
	wire [1:0] buffers__count [0:1];
	wire [0:0] buffers__reset [0:1];
	wire [204:0] buffers__recv__msg [0:1];
	wire [0:0] buffers__recv__rdy [0:1];
	reg [0:0] buffers__recv__val [0:1];
	wire [204:0] buffers__send__msg [0:1];
	reg [0:0] buffers__send__rdy [0:1];
	wire [0:0] buffers__send__val [0:1];
	BypassQueueRTL__0a29fdf63eb28e40 buffers__0(
		.clk(buffers__clk[0]),
		.count(buffers__count[0]),
		.reset(buffers__reset[0]),
		.recv__msg(buffers__recv__msg[0]),
		.recv__rdy(buffers__recv__rdy[0]),
		.recv__val(buffers__recv__val[0]),
		.send__msg(buffers__send__msg[0]),
		.send__rdy(buffers__send__rdy[0]),
		.send__val(buffers__send__val[0])
	);
	BypassQueueRTL__0a29fdf63eb28e40 buffers__1(
		.clk(buffers__clk[1]),
		.count(buffers__count[1]),
		.reset(buffers__reset[1]),
		.recv__msg(buffers__recv__msg[1]),
		.recv__rdy(buffers__recv__rdy[1]),
		.recv__val(buffers__recv__val[1]),
		.send__msg(buffers__send__msg[1]),
		.send__rdy(buffers__send__rdy[1]),
		.send__val(buffers__send__val[1])
	);
	wire [0:0] encoder__clk;
	wire [1:0] encoder__in_;
	wire [0:0] encoder__out;
	wire [0:0] encoder__reset;
	Encoder__in_nbits_2__out_nbits_1 encoder(
		.clk(encoder__clk),
		.in_(encoder__in_),
		.out(encoder__out),
		.reset(encoder__reset)
	);
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_deq_and_send
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_deq_and_send; i = i + 1'd1)
				buffers__send__rdy[sv2v_cast_1(i)] = 1'd0;
		end
		send__msg = buffers__send__msg[encoder__out];
		if (arbiter__grants > 2'd0) begin
			send__val = 1'd1;
			buffers__send__rdy[encoder__out] = send__rdy;
		end
		else
			send__val = 1'd0;
	end
	always @(*) begin : up_enq
		if (_sv2v_0)
			;
		if (recv__en) begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_enq; i = i + 1'd1)
				buffers__recv__val[sv2v_cast_1(i)] = recv__msg[180] == sv2v_cast_1(i);
		end
		else begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_enq; i = i + 1'd1)
				buffers__recv__val[sv2v_cast_1(i)] = 1'd0;
		end
	end
	always @(*) begin : up_yummy
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_4
			reg [31:0] i;
			for (i = 1'd0; i < __const__vc_at_up_yummy; i = i + 1'd1)
				recv__yum[1 - sv2v_cast_1(i)+:1] = buffers__send__val[sv2v_cast_1(i)] & buffers__send__rdy[sv2v_cast_1(i)];
		end
	end
	assign buffers__clk[0] = clk;
	assign buffers__reset[0] = reset;
	assign buffers__clk[1] = clk;
	assign buffers__reset[1] = reset;
	assign arbiter__clk = clk;
	assign arbiter__reset = reset;
	assign encoder__clk = clk;
	assign encoder__reset = reset;
	assign buffers__recv__msg[0] = recv__msg;
	assign arbiter__reqs[0:0] = buffers__send__val[0];
	assign buffers__recv__msg[1] = recv__msg;
	assign arbiter__reqs[1:1] = buffers__send__val[1];
	assign encoder__in_ = arbiter__grants;
	assign arbiter__en = send__val;
	initial _sv2v_0 = 0;
endmodule
module RingNetworkRTL__da41cccc3ca371d8 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [3484:0] recv__msg;
	output wire [16:0] recv__rdy;
	input wire [16:0] recv__val;
	output wire [3484:0] send__msg;
	input wire [16:0] send__rdy;
	output wire [16:0] send__val;
	wire [0:0] recv_adp__clk [0:16];
	wire [0:0] recv_adp__reset [0:16];
	wire [204:0] recv_adp__recv__msg [0:16];
	wire [0:0] recv_adp__recv__rdy [0:16];
	wire [0:0] recv_adp__recv__val [0:16];
	wire [0:0] recv_adp__send__en [0:16];
	wire [204:0] recv_adp__send__msg [0:16];
	wire [1:0] recv_adp__send__yum [0:16];
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__0(
		.clk(recv_adp__clk[0]),
		.reset(recv_adp__reset[0]),
		.recv__msg(recv_adp__recv__msg[0]),
		.recv__rdy(recv_adp__recv__rdy[0]),
		.recv__val(recv_adp__recv__val[0]),
		.send__en(recv_adp__send__en[0]),
		.send__msg(recv_adp__send__msg[0]),
		.send__yum(recv_adp__send__yum[0])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__1(
		.clk(recv_adp__clk[1]),
		.reset(recv_adp__reset[1]),
		.recv__msg(recv_adp__recv__msg[1]),
		.recv__rdy(recv_adp__recv__rdy[1]),
		.recv__val(recv_adp__recv__val[1]),
		.send__en(recv_adp__send__en[1]),
		.send__msg(recv_adp__send__msg[1]),
		.send__yum(recv_adp__send__yum[1])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__2(
		.clk(recv_adp__clk[2]),
		.reset(recv_adp__reset[2]),
		.recv__msg(recv_adp__recv__msg[2]),
		.recv__rdy(recv_adp__recv__rdy[2]),
		.recv__val(recv_adp__recv__val[2]),
		.send__en(recv_adp__send__en[2]),
		.send__msg(recv_adp__send__msg[2]),
		.send__yum(recv_adp__send__yum[2])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__3(
		.clk(recv_adp__clk[3]),
		.reset(recv_adp__reset[3]),
		.recv__msg(recv_adp__recv__msg[3]),
		.recv__rdy(recv_adp__recv__rdy[3]),
		.recv__val(recv_adp__recv__val[3]),
		.send__en(recv_adp__send__en[3]),
		.send__msg(recv_adp__send__msg[3]),
		.send__yum(recv_adp__send__yum[3])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__4(
		.clk(recv_adp__clk[4]),
		.reset(recv_adp__reset[4]),
		.recv__msg(recv_adp__recv__msg[4]),
		.recv__rdy(recv_adp__recv__rdy[4]),
		.recv__val(recv_adp__recv__val[4]),
		.send__en(recv_adp__send__en[4]),
		.send__msg(recv_adp__send__msg[4]),
		.send__yum(recv_adp__send__yum[4])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__5(
		.clk(recv_adp__clk[5]),
		.reset(recv_adp__reset[5]),
		.recv__msg(recv_adp__recv__msg[5]),
		.recv__rdy(recv_adp__recv__rdy[5]),
		.recv__val(recv_adp__recv__val[5]),
		.send__en(recv_adp__send__en[5]),
		.send__msg(recv_adp__send__msg[5]),
		.send__yum(recv_adp__send__yum[5])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__6(
		.clk(recv_adp__clk[6]),
		.reset(recv_adp__reset[6]),
		.recv__msg(recv_adp__recv__msg[6]),
		.recv__rdy(recv_adp__recv__rdy[6]),
		.recv__val(recv_adp__recv__val[6]),
		.send__en(recv_adp__send__en[6]),
		.send__msg(recv_adp__send__msg[6]),
		.send__yum(recv_adp__send__yum[6])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__7(
		.clk(recv_adp__clk[7]),
		.reset(recv_adp__reset[7]),
		.recv__msg(recv_adp__recv__msg[7]),
		.recv__rdy(recv_adp__recv__rdy[7]),
		.recv__val(recv_adp__recv__val[7]),
		.send__en(recv_adp__send__en[7]),
		.send__msg(recv_adp__send__msg[7]),
		.send__yum(recv_adp__send__yum[7])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__8(
		.clk(recv_adp__clk[8]),
		.reset(recv_adp__reset[8]),
		.recv__msg(recv_adp__recv__msg[8]),
		.recv__rdy(recv_adp__recv__rdy[8]),
		.recv__val(recv_adp__recv__val[8]),
		.send__en(recv_adp__send__en[8]),
		.send__msg(recv_adp__send__msg[8]),
		.send__yum(recv_adp__send__yum[8])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__9(
		.clk(recv_adp__clk[9]),
		.reset(recv_adp__reset[9]),
		.recv__msg(recv_adp__recv__msg[9]),
		.recv__rdy(recv_adp__recv__rdy[9]),
		.recv__val(recv_adp__recv__val[9]),
		.send__en(recv_adp__send__en[9]),
		.send__msg(recv_adp__send__msg[9]),
		.send__yum(recv_adp__send__yum[9])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__10(
		.clk(recv_adp__clk[10]),
		.reset(recv_adp__reset[10]),
		.recv__msg(recv_adp__recv__msg[10]),
		.recv__rdy(recv_adp__recv__rdy[10]),
		.recv__val(recv_adp__recv__val[10]),
		.send__en(recv_adp__send__en[10]),
		.send__msg(recv_adp__send__msg[10]),
		.send__yum(recv_adp__send__yum[10])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__11(
		.clk(recv_adp__clk[11]),
		.reset(recv_adp__reset[11]),
		.recv__msg(recv_adp__recv__msg[11]),
		.recv__rdy(recv_adp__recv__rdy[11]),
		.recv__val(recv_adp__recv__val[11]),
		.send__en(recv_adp__send__en[11]),
		.send__msg(recv_adp__send__msg[11]),
		.send__yum(recv_adp__send__yum[11])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__12(
		.clk(recv_adp__clk[12]),
		.reset(recv_adp__reset[12]),
		.recv__msg(recv_adp__recv__msg[12]),
		.recv__rdy(recv_adp__recv__rdy[12]),
		.recv__val(recv_adp__recv__val[12]),
		.send__en(recv_adp__send__en[12]),
		.send__msg(recv_adp__send__msg[12]),
		.send__yum(recv_adp__send__yum[12])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__13(
		.clk(recv_adp__clk[13]),
		.reset(recv_adp__reset[13]),
		.recv__msg(recv_adp__recv__msg[13]),
		.recv__rdy(recv_adp__recv__rdy[13]),
		.recv__val(recv_adp__recv__val[13]),
		.send__en(recv_adp__send__en[13]),
		.send__msg(recv_adp__send__msg[13]),
		.send__yum(recv_adp__send__yum[13])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__14(
		.clk(recv_adp__clk[14]),
		.reset(recv_adp__reset[14]),
		.recv__msg(recv_adp__recv__msg[14]),
		.recv__rdy(recv_adp__recv__rdy[14]),
		.recv__val(recv_adp__recv__val[14]),
		.send__en(recv_adp__send__en[14]),
		.send__msg(recv_adp__send__msg[14]),
		.send__yum(recv_adp__send__yum[14])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__15(
		.clk(recv_adp__clk[15]),
		.reset(recv_adp__reset[15]),
		.recv__msg(recv_adp__recv__msg[15]),
		.recv__rdy(recv_adp__recv__rdy[15]),
		.recv__val(recv_adp__recv__val[15]),
		.send__en(recv_adp__send__en[15]),
		.send__msg(recv_adp__send__msg[15]),
		.send__yum(recv_adp__send__yum[15])
	);
	RecvRTL2CreditSendRTL__1262563752d17653 recv_adp__16(
		.clk(recv_adp__clk[16]),
		.reset(recv_adp__reset[16]),
		.recv__msg(recv_adp__recv__msg[16]),
		.recv__rdy(recv_adp__recv__rdy[16]),
		.recv__val(recv_adp__recv__val[16]),
		.send__en(recv_adp__send__en[16]),
		.send__msg(recv_adp__send__msg[16]),
		.send__yum(recv_adp__send__yum[16])
	);
	wire [0:0] routers__clk [0:16];
	reg [4:0] routers__pos [0:16];
	wire [0:0] routers__reset [0:16];
	wire [2:0] routers__recv__en [0:16];
	wire [614:0] routers__recv__msg [0:16];
	wire [5:0] routers__recv__yum [0:16];
	wire [2:0] routers__send__en [0:16];
	wire [614:0] routers__send__msg [0:16];
	wire [5:0] routers__send__yum [0:16];
	RingRouterRTL__2ef3c3d33e289860 routers__0(
		.clk(routers__clk[0]),
		.pos(routers__pos[0]),
		.reset(routers__reset[0]),
		.recv__en(routers__recv__en[0]),
		.recv__msg(routers__recv__msg[0]),
		.recv__yum(routers__recv__yum[0]),
		.send__en(routers__send__en[0]),
		.send__msg(routers__send__msg[0]),
		.send__yum(routers__send__yum[0])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__1(
		.clk(routers__clk[1]),
		.pos(routers__pos[1]),
		.reset(routers__reset[1]),
		.recv__en(routers__recv__en[1]),
		.recv__msg(routers__recv__msg[1]),
		.recv__yum(routers__recv__yum[1]),
		.send__en(routers__send__en[1]),
		.send__msg(routers__send__msg[1]),
		.send__yum(routers__send__yum[1])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__2(
		.clk(routers__clk[2]),
		.pos(routers__pos[2]),
		.reset(routers__reset[2]),
		.recv__en(routers__recv__en[2]),
		.recv__msg(routers__recv__msg[2]),
		.recv__yum(routers__recv__yum[2]),
		.send__en(routers__send__en[2]),
		.send__msg(routers__send__msg[2]),
		.send__yum(routers__send__yum[2])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__3(
		.clk(routers__clk[3]),
		.pos(routers__pos[3]),
		.reset(routers__reset[3]),
		.recv__en(routers__recv__en[3]),
		.recv__msg(routers__recv__msg[3]),
		.recv__yum(routers__recv__yum[3]),
		.send__en(routers__send__en[3]),
		.send__msg(routers__send__msg[3]),
		.send__yum(routers__send__yum[3])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__4(
		.clk(routers__clk[4]),
		.pos(routers__pos[4]),
		.reset(routers__reset[4]),
		.recv__en(routers__recv__en[4]),
		.recv__msg(routers__recv__msg[4]),
		.recv__yum(routers__recv__yum[4]),
		.send__en(routers__send__en[4]),
		.send__msg(routers__send__msg[4]),
		.send__yum(routers__send__yum[4])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__5(
		.clk(routers__clk[5]),
		.pos(routers__pos[5]),
		.reset(routers__reset[5]),
		.recv__en(routers__recv__en[5]),
		.recv__msg(routers__recv__msg[5]),
		.recv__yum(routers__recv__yum[5]),
		.send__en(routers__send__en[5]),
		.send__msg(routers__send__msg[5]),
		.send__yum(routers__send__yum[5])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__6(
		.clk(routers__clk[6]),
		.pos(routers__pos[6]),
		.reset(routers__reset[6]),
		.recv__en(routers__recv__en[6]),
		.recv__msg(routers__recv__msg[6]),
		.recv__yum(routers__recv__yum[6]),
		.send__en(routers__send__en[6]),
		.send__msg(routers__send__msg[6]),
		.send__yum(routers__send__yum[6])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__7(
		.clk(routers__clk[7]),
		.pos(routers__pos[7]),
		.reset(routers__reset[7]),
		.recv__en(routers__recv__en[7]),
		.recv__msg(routers__recv__msg[7]),
		.recv__yum(routers__recv__yum[7]),
		.send__en(routers__send__en[7]),
		.send__msg(routers__send__msg[7]),
		.send__yum(routers__send__yum[7])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__8(
		.clk(routers__clk[8]),
		.pos(routers__pos[8]),
		.reset(routers__reset[8]),
		.recv__en(routers__recv__en[8]),
		.recv__msg(routers__recv__msg[8]),
		.recv__yum(routers__recv__yum[8]),
		.send__en(routers__send__en[8]),
		.send__msg(routers__send__msg[8]),
		.send__yum(routers__send__yum[8])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__9(
		.clk(routers__clk[9]),
		.pos(routers__pos[9]),
		.reset(routers__reset[9]),
		.recv__en(routers__recv__en[9]),
		.recv__msg(routers__recv__msg[9]),
		.recv__yum(routers__recv__yum[9]),
		.send__en(routers__send__en[9]),
		.send__msg(routers__send__msg[9]),
		.send__yum(routers__send__yum[9])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__10(
		.clk(routers__clk[10]),
		.pos(routers__pos[10]),
		.reset(routers__reset[10]),
		.recv__en(routers__recv__en[10]),
		.recv__msg(routers__recv__msg[10]),
		.recv__yum(routers__recv__yum[10]),
		.send__en(routers__send__en[10]),
		.send__msg(routers__send__msg[10]),
		.send__yum(routers__send__yum[10])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__11(
		.clk(routers__clk[11]),
		.pos(routers__pos[11]),
		.reset(routers__reset[11]),
		.recv__en(routers__recv__en[11]),
		.recv__msg(routers__recv__msg[11]),
		.recv__yum(routers__recv__yum[11]),
		.send__en(routers__send__en[11]),
		.send__msg(routers__send__msg[11]),
		.send__yum(routers__send__yum[11])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__12(
		.clk(routers__clk[12]),
		.pos(routers__pos[12]),
		.reset(routers__reset[12]),
		.recv__en(routers__recv__en[12]),
		.recv__msg(routers__recv__msg[12]),
		.recv__yum(routers__recv__yum[12]),
		.send__en(routers__send__en[12]),
		.send__msg(routers__send__msg[12]),
		.send__yum(routers__send__yum[12])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__13(
		.clk(routers__clk[13]),
		.pos(routers__pos[13]),
		.reset(routers__reset[13]),
		.recv__en(routers__recv__en[13]),
		.recv__msg(routers__recv__msg[13]),
		.recv__yum(routers__recv__yum[13]),
		.send__en(routers__send__en[13]),
		.send__msg(routers__send__msg[13]),
		.send__yum(routers__send__yum[13])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__14(
		.clk(routers__clk[14]),
		.pos(routers__pos[14]),
		.reset(routers__reset[14]),
		.recv__en(routers__recv__en[14]),
		.recv__msg(routers__recv__msg[14]),
		.recv__yum(routers__recv__yum[14]),
		.send__en(routers__send__en[14]),
		.send__msg(routers__send__msg[14]),
		.send__yum(routers__send__yum[14])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__15(
		.clk(routers__clk[15]),
		.pos(routers__pos[15]),
		.reset(routers__reset[15]),
		.recv__en(routers__recv__en[15]),
		.recv__msg(routers__recv__msg[15]),
		.recv__yum(routers__recv__yum[15]),
		.send__en(routers__send__en[15]),
		.send__msg(routers__send__msg[15]),
		.send__yum(routers__send__yum[15])
	);
	RingRouterRTL__2ef3c3d33e289860 routers__16(
		.clk(routers__clk[16]),
		.pos(routers__pos[16]),
		.reset(routers__reset[16]),
		.recv__en(routers__recv__en[16]),
		.recv__msg(routers__recv__msg[16]),
		.recv__yum(routers__recv__yum[16]),
		.send__en(routers__send__en[16]),
		.send__msg(routers__send__msg[16]),
		.send__yum(routers__send__yum[16])
	);
	wire [0:0] send_adp__clk [0:16];
	wire [0:0] send_adp__reset [0:16];
	wire [0:0] send_adp__recv__en [0:16];
	wire [204:0] send_adp__recv__msg [0:16];
	wire [1:0] send_adp__recv__yum [0:16];
	wire [204:0] send_adp__send__msg [0:16];
	wire [0:0] send_adp__send__rdy [0:16];
	wire [0:0] send_adp__send__val [0:16];
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__0(
		.clk(send_adp__clk[0]),
		.reset(send_adp__reset[0]),
		.recv__en(send_adp__recv__en[0]),
		.recv__msg(send_adp__recv__msg[0]),
		.recv__yum(send_adp__recv__yum[0]),
		.send__msg(send_adp__send__msg[0]),
		.send__rdy(send_adp__send__rdy[0]),
		.send__val(send_adp__send__val[0])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__1(
		.clk(send_adp__clk[1]),
		.reset(send_adp__reset[1]),
		.recv__en(send_adp__recv__en[1]),
		.recv__msg(send_adp__recv__msg[1]),
		.recv__yum(send_adp__recv__yum[1]),
		.send__msg(send_adp__send__msg[1]),
		.send__rdy(send_adp__send__rdy[1]),
		.send__val(send_adp__send__val[1])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__2(
		.clk(send_adp__clk[2]),
		.reset(send_adp__reset[2]),
		.recv__en(send_adp__recv__en[2]),
		.recv__msg(send_adp__recv__msg[2]),
		.recv__yum(send_adp__recv__yum[2]),
		.send__msg(send_adp__send__msg[2]),
		.send__rdy(send_adp__send__rdy[2]),
		.send__val(send_adp__send__val[2])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__3(
		.clk(send_adp__clk[3]),
		.reset(send_adp__reset[3]),
		.recv__en(send_adp__recv__en[3]),
		.recv__msg(send_adp__recv__msg[3]),
		.recv__yum(send_adp__recv__yum[3]),
		.send__msg(send_adp__send__msg[3]),
		.send__rdy(send_adp__send__rdy[3]),
		.send__val(send_adp__send__val[3])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__4(
		.clk(send_adp__clk[4]),
		.reset(send_adp__reset[4]),
		.recv__en(send_adp__recv__en[4]),
		.recv__msg(send_adp__recv__msg[4]),
		.recv__yum(send_adp__recv__yum[4]),
		.send__msg(send_adp__send__msg[4]),
		.send__rdy(send_adp__send__rdy[4]),
		.send__val(send_adp__send__val[4])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__5(
		.clk(send_adp__clk[5]),
		.reset(send_adp__reset[5]),
		.recv__en(send_adp__recv__en[5]),
		.recv__msg(send_adp__recv__msg[5]),
		.recv__yum(send_adp__recv__yum[5]),
		.send__msg(send_adp__send__msg[5]),
		.send__rdy(send_adp__send__rdy[5]),
		.send__val(send_adp__send__val[5])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__6(
		.clk(send_adp__clk[6]),
		.reset(send_adp__reset[6]),
		.recv__en(send_adp__recv__en[6]),
		.recv__msg(send_adp__recv__msg[6]),
		.recv__yum(send_adp__recv__yum[6]),
		.send__msg(send_adp__send__msg[6]),
		.send__rdy(send_adp__send__rdy[6]),
		.send__val(send_adp__send__val[6])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__7(
		.clk(send_adp__clk[7]),
		.reset(send_adp__reset[7]),
		.recv__en(send_adp__recv__en[7]),
		.recv__msg(send_adp__recv__msg[7]),
		.recv__yum(send_adp__recv__yum[7]),
		.send__msg(send_adp__send__msg[7]),
		.send__rdy(send_adp__send__rdy[7]),
		.send__val(send_adp__send__val[7])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__8(
		.clk(send_adp__clk[8]),
		.reset(send_adp__reset[8]),
		.recv__en(send_adp__recv__en[8]),
		.recv__msg(send_adp__recv__msg[8]),
		.recv__yum(send_adp__recv__yum[8]),
		.send__msg(send_adp__send__msg[8]),
		.send__rdy(send_adp__send__rdy[8]),
		.send__val(send_adp__send__val[8])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__9(
		.clk(send_adp__clk[9]),
		.reset(send_adp__reset[9]),
		.recv__en(send_adp__recv__en[9]),
		.recv__msg(send_adp__recv__msg[9]),
		.recv__yum(send_adp__recv__yum[9]),
		.send__msg(send_adp__send__msg[9]),
		.send__rdy(send_adp__send__rdy[9]),
		.send__val(send_adp__send__val[9])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__10(
		.clk(send_adp__clk[10]),
		.reset(send_adp__reset[10]),
		.recv__en(send_adp__recv__en[10]),
		.recv__msg(send_adp__recv__msg[10]),
		.recv__yum(send_adp__recv__yum[10]),
		.send__msg(send_adp__send__msg[10]),
		.send__rdy(send_adp__send__rdy[10]),
		.send__val(send_adp__send__val[10])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__11(
		.clk(send_adp__clk[11]),
		.reset(send_adp__reset[11]),
		.recv__en(send_adp__recv__en[11]),
		.recv__msg(send_adp__recv__msg[11]),
		.recv__yum(send_adp__recv__yum[11]),
		.send__msg(send_adp__send__msg[11]),
		.send__rdy(send_adp__send__rdy[11]),
		.send__val(send_adp__send__val[11])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__12(
		.clk(send_adp__clk[12]),
		.reset(send_adp__reset[12]),
		.recv__en(send_adp__recv__en[12]),
		.recv__msg(send_adp__recv__msg[12]),
		.recv__yum(send_adp__recv__yum[12]),
		.send__msg(send_adp__send__msg[12]),
		.send__rdy(send_adp__send__rdy[12]),
		.send__val(send_adp__send__val[12])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__13(
		.clk(send_adp__clk[13]),
		.reset(send_adp__reset[13]),
		.recv__en(send_adp__recv__en[13]),
		.recv__msg(send_adp__recv__msg[13]),
		.recv__yum(send_adp__recv__yum[13]),
		.send__msg(send_adp__send__msg[13]),
		.send__rdy(send_adp__send__rdy[13]),
		.send__val(send_adp__send__val[13])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__14(
		.clk(send_adp__clk[14]),
		.reset(send_adp__reset[14]),
		.recv__en(send_adp__recv__en[14]),
		.recv__msg(send_adp__recv__msg[14]),
		.recv__yum(send_adp__recv__yum[14]),
		.send__msg(send_adp__send__msg[14]),
		.send__rdy(send_adp__send__rdy[14]),
		.send__val(send_adp__send__val[14])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__15(
		.clk(send_adp__clk[15]),
		.reset(send_adp__reset[15]),
		.recv__en(send_adp__recv__en[15]),
		.recv__msg(send_adp__recv__msg[15]),
		.recv__yum(send_adp__recv__yum[15]),
		.send__msg(send_adp__send__msg[15]),
		.send__rdy(send_adp__send__rdy[15]),
		.send__val(send_adp__send__val[15])
	);
	CreditRecvRTL2SendRTL__aef165d250dc3d5e send_adp__16(
		.clk(send_adp__clk[16]),
		.reset(send_adp__reset[16]),
		.recv__en(send_adp__recv__en[16]),
		.recv__msg(send_adp__recv__msg[16]),
		.recv__yum(send_adp__recv__yum[16]),
		.send__msg(send_adp__send__msg[16]),
		.send__rdy(send_adp__send__rdy[16]),
		.send__val(send_adp__send__val[16])
	);
	function automatic [4:0] sv2v_cast_5;
		input reg [4:0] inp;
		sv2v_cast_5 = inp;
	endfunction
	always @(*) begin : up_pos
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] r;
			for (r = 1'd0; r < 5'd17; r = r + 1'd1)
				routers__pos[sv2v_cast_5(r)] = sv2v_cast_5(r);
		end
	end
	assign routers__clk[0] = clk;
	assign routers__reset[0] = reset;
	assign routers__clk[1] = clk;
	assign routers__reset[1] = reset;
	assign routers__clk[2] = clk;
	assign routers__reset[2] = reset;
	assign routers__clk[3] = clk;
	assign routers__reset[3] = reset;
	assign routers__clk[4] = clk;
	assign routers__reset[4] = reset;
	assign routers__clk[5] = clk;
	assign routers__reset[5] = reset;
	assign routers__clk[6] = clk;
	assign routers__reset[6] = reset;
	assign routers__clk[7] = clk;
	assign routers__reset[7] = reset;
	assign routers__clk[8] = clk;
	assign routers__reset[8] = reset;
	assign routers__clk[9] = clk;
	assign routers__reset[9] = reset;
	assign routers__clk[10] = clk;
	assign routers__reset[10] = reset;
	assign routers__clk[11] = clk;
	assign routers__reset[11] = reset;
	assign routers__clk[12] = clk;
	assign routers__reset[12] = reset;
	assign routers__clk[13] = clk;
	assign routers__reset[13] = reset;
	assign routers__clk[14] = clk;
	assign routers__reset[14] = reset;
	assign routers__clk[15] = clk;
	assign routers__reset[15] = reset;
	assign routers__clk[16] = clk;
	assign routers__reset[16] = reset;
	assign recv_adp__clk[0] = clk;
	assign recv_adp__reset[0] = reset;
	assign recv_adp__clk[1] = clk;
	assign recv_adp__reset[1] = reset;
	assign recv_adp__clk[2] = clk;
	assign recv_adp__reset[2] = reset;
	assign recv_adp__clk[3] = clk;
	assign recv_adp__reset[3] = reset;
	assign recv_adp__clk[4] = clk;
	assign recv_adp__reset[4] = reset;
	assign recv_adp__clk[5] = clk;
	assign recv_adp__reset[5] = reset;
	assign recv_adp__clk[6] = clk;
	assign recv_adp__reset[6] = reset;
	assign recv_adp__clk[7] = clk;
	assign recv_adp__reset[7] = reset;
	assign recv_adp__clk[8] = clk;
	assign recv_adp__reset[8] = reset;
	assign recv_adp__clk[9] = clk;
	assign recv_adp__reset[9] = reset;
	assign recv_adp__clk[10] = clk;
	assign recv_adp__reset[10] = reset;
	assign recv_adp__clk[11] = clk;
	assign recv_adp__reset[11] = reset;
	assign recv_adp__clk[12] = clk;
	assign recv_adp__reset[12] = reset;
	assign recv_adp__clk[13] = clk;
	assign recv_adp__reset[13] = reset;
	assign recv_adp__clk[14] = clk;
	assign recv_adp__reset[14] = reset;
	assign recv_adp__clk[15] = clk;
	assign recv_adp__reset[15] = reset;
	assign recv_adp__clk[16] = clk;
	assign recv_adp__reset[16] = reset;
	assign send_adp__clk[0] = clk;
	assign send_adp__reset[0] = reset;
	assign send_adp__clk[1] = clk;
	assign send_adp__reset[1] = reset;
	assign send_adp__clk[2] = clk;
	assign send_adp__reset[2] = reset;
	assign send_adp__clk[3] = clk;
	assign send_adp__reset[3] = reset;
	assign send_adp__clk[4] = clk;
	assign send_adp__reset[4] = reset;
	assign send_adp__clk[5] = clk;
	assign send_adp__reset[5] = reset;
	assign send_adp__clk[6] = clk;
	assign send_adp__reset[6] = reset;
	assign send_adp__clk[7] = clk;
	assign send_adp__reset[7] = reset;
	assign send_adp__clk[8] = clk;
	assign send_adp__reset[8] = reset;
	assign send_adp__clk[9] = clk;
	assign send_adp__reset[9] = reset;
	assign send_adp__clk[10] = clk;
	assign send_adp__reset[10] = reset;
	assign send_adp__clk[11] = clk;
	assign send_adp__reset[11] = reset;
	assign send_adp__clk[12] = clk;
	assign send_adp__reset[12] = reset;
	assign send_adp__clk[13] = clk;
	assign send_adp__reset[13] = reset;
	assign send_adp__clk[14] = clk;
	assign send_adp__reset[14] = reset;
	assign send_adp__clk[15] = clk;
	assign send_adp__reset[15] = reset;
	assign send_adp__clk[16] = clk;
	assign send_adp__reset[16] = reset;
	assign routers__recv__en[1][2+:1] = routers__send__en[0][1+:1];
	assign routers__recv__msg[1][410+:205] = routers__send__msg[0][205+:205];
	assign routers__send__yum[0][3+:1] = routers__recv__yum[1][5+:1];
	assign routers__send__yum[0][2+:1] = routers__recv__yum[1][4+:1];
	assign routers__recv__en[0][1+:1] = routers__send__en[1][2+:1];
	assign routers__recv__msg[0][205+:205] = routers__send__msg[1][410+:205];
	assign routers__send__yum[1][5+:1] = routers__recv__yum[0][3+:1];
	assign routers__send__yum[1][4+:1] = routers__recv__yum[0][2+:1];
	assign recv_adp__recv__msg[0] = recv__msg[3280+:205];
	assign recv__rdy[16+:1] = recv_adp__recv__rdy[0];
	assign recv_adp__recv__val[0] = recv__val[16+:1];
	assign routers__recv__en[0][0+:1] = recv_adp__send__en[0];
	assign routers__recv__msg[0][0+:205] = recv_adp__send__msg[0];
	assign recv_adp__send__yum[0][1+:1] = routers__recv__yum[0][1+:1];
	assign recv_adp__send__yum[0][0+:1] = routers__recv__yum[0][0+:1];
	assign send_adp__recv__en[0] = routers__send__en[0][0+:1];
	assign send_adp__recv__msg[0] = routers__send__msg[0][0+:205];
	assign routers__send__yum[0][1+:1] = send_adp__recv__yum[0][1+:1];
	assign routers__send__yum[0][0+:1] = send_adp__recv__yum[0][0+:1];
	assign send__msg[3280+:205] = send_adp__send__msg[0];
	assign send_adp__send__rdy[0] = send__rdy[16+:1];
	assign send__val[16+:1] = send_adp__send__val[0];
	assign routers__recv__en[2][2+:1] = routers__send__en[1][1+:1];
	assign routers__recv__msg[2][410+:205] = routers__send__msg[1][205+:205];
	assign routers__send__yum[1][3+:1] = routers__recv__yum[2][5+:1];
	assign routers__send__yum[1][2+:1] = routers__recv__yum[2][4+:1];
	assign routers__recv__en[1][1+:1] = routers__send__en[2][2+:1];
	assign routers__recv__msg[1][205+:205] = routers__send__msg[2][410+:205];
	assign routers__send__yum[2][5+:1] = routers__recv__yum[1][3+:1];
	assign routers__send__yum[2][4+:1] = routers__recv__yum[1][2+:1];
	assign recv_adp__recv__msg[1] = recv__msg[3075+:205];
	assign recv__rdy[15+:1] = recv_adp__recv__rdy[1];
	assign recv_adp__recv__val[1] = recv__val[15+:1];
	assign routers__recv__en[1][0+:1] = recv_adp__send__en[1];
	assign routers__recv__msg[1][0+:205] = recv_adp__send__msg[1];
	assign recv_adp__send__yum[1][1+:1] = routers__recv__yum[1][1+:1];
	assign recv_adp__send__yum[1][0+:1] = routers__recv__yum[1][0+:1];
	assign send_adp__recv__en[1] = routers__send__en[1][0+:1];
	assign send_adp__recv__msg[1] = routers__send__msg[1][0+:205];
	assign routers__send__yum[1][1+:1] = send_adp__recv__yum[1][1+:1];
	assign routers__send__yum[1][0+:1] = send_adp__recv__yum[1][0+:1];
	assign send__msg[3075+:205] = send_adp__send__msg[1];
	assign send_adp__send__rdy[1] = send__rdy[15+:1];
	assign send__val[15+:1] = send_adp__send__val[1];
	assign routers__recv__en[3][2+:1] = routers__send__en[2][1+:1];
	assign routers__recv__msg[3][410+:205] = routers__send__msg[2][205+:205];
	assign routers__send__yum[2][3+:1] = routers__recv__yum[3][5+:1];
	assign routers__send__yum[2][2+:1] = routers__recv__yum[3][4+:1];
	assign routers__recv__en[2][1+:1] = routers__send__en[3][2+:1];
	assign routers__recv__msg[2][205+:205] = routers__send__msg[3][410+:205];
	assign routers__send__yum[3][5+:1] = routers__recv__yum[2][3+:1];
	assign routers__send__yum[3][4+:1] = routers__recv__yum[2][2+:1];
	assign recv_adp__recv__msg[2] = recv__msg[2870+:205];
	assign recv__rdy[14+:1] = recv_adp__recv__rdy[2];
	assign recv_adp__recv__val[2] = recv__val[14+:1];
	assign routers__recv__en[2][0+:1] = recv_adp__send__en[2];
	assign routers__recv__msg[2][0+:205] = recv_adp__send__msg[2];
	assign recv_adp__send__yum[2][1+:1] = routers__recv__yum[2][1+:1];
	assign recv_adp__send__yum[2][0+:1] = routers__recv__yum[2][0+:1];
	assign send_adp__recv__en[2] = routers__send__en[2][0+:1];
	assign send_adp__recv__msg[2] = routers__send__msg[2][0+:205];
	assign routers__send__yum[2][1+:1] = send_adp__recv__yum[2][1+:1];
	assign routers__send__yum[2][0+:1] = send_adp__recv__yum[2][0+:1];
	assign send__msg[2870+:205] = send_adp__send__msg[2];
	assign send_adp__send__rdy[2] = send__rdy[14+:1];
	assign send__val[14+:1] = send_adp__send__val[2];
	assign routers__recv__en[4][2+:1] = routers__send__en[3][1+:1];
	assign routers__recv__msg[4][410+:205] = routers__send__msg[3][205+:205];
	assign routers__send__yum[3][3+:1] = routers__recv__yum[4][5+:1];
	assign routers__send__yum[3][2+:1] = routers__recv__yum[4][4+:1];
	assign routers__recv__en[3][1+:1] = routers__send__en[4][2+:1];
	assign routers__recv__msg[3][205+:205] = routers__send__msg[4][410+:205];
	assign routers__send__yum[4][5+:1] = routers__recv__yum[3][3+:1];
	assign routers__send__yum[4][4+:1] = routers__recv__yum[3][2+:1];
	assign recv_adp__recv__msg[3] = recv__msg[2665+:205];
	assign recv__rdy[13+:1] = recv_adp__recv__rdy[3];
	assign recv_adp__recv__val[3] = recv__val[13+:1];
	assign routers__recv__en[3][0+:1] = recv_adp__send__en[3];
	assign routers__recv__msg[3][0+:205] = recv_adp__send__msg[3];
	assign recv_adp__send__yum[3][1+:1] = routers__recv__yum[3][1+:1];
	assign recv_adp__send__yum[3][0+:1] = routers__recv__yum[3][0+:1];
	assign send_adp__recv__en[3] = routers__send__en[3][0+:1];
	assign send_adp__recv__msg[3] = routers__send__msg[3][0+:205];
	assign routers__send__yum[3][1+:1] = send_adp__recv__yum[3][1+:1];
	assign routers__send__yum[3][0+:1] = send_adp__recv__yum[3][0+:1];
	assign send__msg[2665+:205] = send_adp__send__msg[3];
	assign send_adp__send__rdy[3] = send__rdy[13+:1];
	assign send__val[13+:1] = send_adp__send__val[3];
	assign routers__recv__en[5][2+:1] = routers__send__en[4][1+:1];
	assign routers__recv__msg[5][410+:205] = routers__send__msg[4][205+:205];
	assign routers__send__yum[4][3+:1] = routers__recv__yum[5][5+:1];
	assign routers__send__yum[4][2+:1] = routers__recv__yum[5][4+:1];
	assign routers__recv__en[4][1+:1] = routers__send__en[5][2+:1];
	assign routers__recv__msg[4][205+:205] = routers__send__msg[5][410+:205];
	assign routers__send__yum[5][5+:1] = routers__recv__yum[4][3+:1];
	assign routers__send__yum[5][4+:1] = routers__recv__yum[4][2+:1];
	assign recv_adp__recv__msg[4] = recv__msg[2460+:205];
	assign recv__rdy[12+:1] = recv_adp__recv__rdy[4];
	assign recv_adp__recv__val[4] = recv__val[12+:1];
	assign routers__recv__en[4][0+:1] = recv_adp__send__en[4];
	assign routers__recv__msg[4][0+:205] = recv_adp__send__msg[4];
	assign recv_adp__send__yum[4][1+:1] = routers__recv__yum[4][1+:1];
	assign recv_adp__send__yum[4][0+:1] = routers__recv__yum[4][0+:1];
	assign send_adp__recv__en[4] = routers__send__en[4][0+:1];
	assign send_adp__recv__msg[4] = routers__send__msg[4][0+:205];
	assign routers__send__yum[4][1+:1] = send_adp__recv__yum[4][1+:1];
	assign routers__send__yum[4][0+:1] = send_adp__recv__yum[4][0+:1];
	assign send__msg[2460+:205] = send_adp__send__msg[4];
	assign send_adp__send__rdy[4] = send__rdy[12+:1];
	assign send__val[12+:1] = send_adp__send__val[4];
	assign routers__recv__en[6][2+:1] = routers__send__en[5][1+:1];
	assign routers__recv__msg[6][410+:205] = routers__send__msg[5][205+:205];
	assign routers__send__yum[5][3+:1] = routers__recv__yum[6][5+:1];
	assign routers__send__yum[5][2+:1] = routers__recv__yum[6][4+:1];
	assign routers__recv__en[5][1+:1] = routers__send__en[6][2+:1];
	assign routers__recv__msg[5][205+:205] = routers__send__msg[6][410+:205];
	assign routers__send__yum[6][5+:1] = routers__recv__yum[5][3+:1];
	assign routers__send__yum[6][4+:1] = routers__recv__yum[5][2+:1];
	assign recv_adp__recv__msg[5] = recv__msg[2255+:205];
	assign recv__rdy[11+:1] = recv_adp__recv__rdy[5];
	assign recv_adp__recv__val[5] = recv__val[11+:1];
	assign routers__recv__en[5][0+:1] = recv_adp__send__en[5];
	assign routers__recv__msg[5][0+:205] = recv_adp__send__msg[5];
	assign recv_adp__send__yum[5][1+:1] = routers__recv__yum[5][1+:1];
	assign recv_adp__send__yum[5][0+:1] = routers__recv__yum[5][0+:1];
	assign send_adp__recv__en[5] = routers__send__en[5][0+:1];
	assign send_adp__recv__msg[5] = routers__send__msg[5][0+:205];
	assign routers__send__yum[5][1+:1] = send_adp__recv__yum[5][1+:1];
	assign routers__send__yum[5][0+:1] = send_adp__recv__yum[5][0+:1];
	assign send__msg[2255+:205] = send_adp__send__msg[5];
	assign send_adp__send__rdy[5] = send__rdy[11+:1];
	assign send__val[11+:1] = send_adp__send__val[5];
	assign routers__recv__en[7][2+:1] = routers__send__en[6][1+:1];
	assign routers__recv__msg[7][410+:205] = routers__send__msg[6][205+:205];
	assign routers__send__yum[6][3+:1] = routers__recv__yum[7][5+:1];
	assign routers__send__yum[6][2+:1] = routers__recv__yum[7][4+:1];
	assign routers__recv__en[6][1+:1] = routers__send__en[7][2+:1];
	assign routers__recv__msg[6][205+:205] = routers__send__msg[7][410+:205];
	assign routers__send__yum[7][5+:1] = routers__recv__yum[6][3+:1];
	assign routers__send__yum[7][4+:1] = routers__recv__yum[6][2+:1];
	assign recv_adp__recv__msg[6] = recv__msg[2050+:205];
	assign recv__rdy[10+:1] = recv_adp__recv__rdy[6];
	assign recv_adp__recv__val[6] = recv__val[10+:1];
	assign routers__recv__en[6][0+:1] = recv_adp__send__en[6];
	assign routers__recv__msg[6][0+:205] = recv_adp__send__msg[6];
	assign recv_adp__send__yum[6][1+:1] = routers__recv__yum[6][1+:1];
	assign recv_adp__send__yum[6][0+:1] = routers__recv__yum[6][0+:1];
	assign send_adp__recv__en[6] = routers__send__en[6][0+:1];
	assign send_adp__recv__msg[6] = routers__send__msg[6][0+:205];
	assign routers__send__yum[6][1+:1] = send_adp__recv__yum[6][1+:1];
	assign routers__send__yum[6][0+:1] = send_adp__recv__yum[6][0+:1];
	assign send__msg[2050+:205] = send_adp__send__msg[6];
	assign send_adp__send__rdy[6] = send__rdy[10+:1];
	assign send__val[10+:1] = send_adp__send__val[6];
	assign routers__recv__en[8][2+:1] = routers__send__en[7][1+:1];
	assign routers__recv__msg[8][410+:205] = routers__send__msg[7][205+:205];
	assign routers__send__yum[7][3+:1] = routers__recv__yum[8][5+:1];
	assign routers__send__yum[7][2+:1] = routers__recv__yum[8][4+:1];
	assign routers__recv__en[7][1+:1] = routers__send__en[8][2+:1];
	assign routers__recv__msg[7][205+:205] = routers__send__msg[8][410+:205];
	assign routers__send__yum[8][5+:1] = routers__recv__yum[7][3+:1];
	assign routers__send__yum[8][4+:1] = routers__recv__yum[7][2+:1];
	assign recv_adp__recv__msg[7] = recv__msg[1845+:205];
	assign recv__rdy[9+:1] = recv_adp__recv__rdy[7];
	assign recv_adp__recv__val[7] = recv__val[9+:1];
	assign routers__recv__en[7][0+:1] = recv_adp__send__en[7];
	assign routers__recv__msg[7][0+:205] = recv_adp__send__msg[7];
	assign recv_adp__send__yum[7][1+:1] = routers__recv__yum[7][1+:1];
	assign recv_adp__send__yum[7][0+:1] = routers__recv__yum[7][0+:1];
	assign send_adp__recv__en[7] = routers__send__en[7][0+:1];
	assign send_adp__recv__msg[7] = routers__send__msg[7][0+:205];
	assign routers__send__yum[7][1+:1] = send_adp__recv__yum[7][1+:1];
	assign routers__send__yum[7][0+:1] = send_adp__recv__yum[7][0+:1];
	assign send__msg[1845+:205] = send_adp__send__msg[7];
	assign send_adp__send__rdy[7] = send__rdy[9+:1];
	assign send__val[9+:1] = send_adp__send__val[7];
	assign routers__recv__en[9][2+:1] = routers__send__en[8][1+:1];
	assign routers__recv__msg[9][410+:205] = routers__send__msg[8][205+:205];
	assign routers__send__yum[8][3+:1] = routers__recv__yum[9][5+:1];
	assign routers__send__yum[8][2+:1] = routers__recv__yum[9][4+:1];
	assign routers__recv__en[8][1+:1] = routers__send__en[9][2+:1];
	assign routers__recv__msg[8][205+:205] = routers__send__msg[9][410+:205];
	assign routers__send__yum[9][5+:1] = routers__recv__yum[8][3+:1];
	assign routers__send__yum[9][4+:1] = routers__recv__yum[8][2+:1];
	assign recv_adp__recv__msg[8] = recv__msg[1640+:205];
	assign recv__rdy[8+:1] = recv_adp__recv__rdy[8];
	assign recv_adp__recv__val[8] = recv__val[8+:1];
	assign routers__recv__en[8][0+:1] = recv_adp__send__en[8];
	assign routers__recv__msg[8][0+:205] = recv_adp__send__msg[8];
	assign recv_adp__send__yum[8][1+:1] = routers__recv__yum[8][1+:1];
	assign recv_adp__send__yum[8][0+:1] = routers__recv__yum[8][0+:1];
	assign send_adp__recv__en[8] = routers__send__en[8][0+:1];
	assign send_adp__recv__msg[8] = routers__send__msg[8][0+:205];
	assign routers__send__yum[8][1+:1] = send_adp__recv__yum[8][1+:1];
	assign routers__send__yum[8][0+:1] = send_adp__recv__yum[8][0+:1];
	assign send__msg[1640+:205] = send_adp__send__msg[8];
	assign send_adp__send__rdy[8] = send__rdy[8+:1];
	assign send__val[8+:1] = send_adp__send__val[8];
	assign routers__recv__en[10][2+:1] = routers__send__en[9][1+:1];
	assign routers__recv__msg[10][410+:205] = routers__send__msg[9][205+:205];
	assign routers__send__yum[9][3+:1] = routers__recv__yum[10][5+:1];
	assign routers__send__yum[9][2+:1] = routers__recv__yum[10][4+:1];
	assign routers__recv__en[9][1+:1] = routers__send__en[10][2+:1];
	assign routers__recv__msg[9][205+:205] = routers__send__msg[10][410+:205];
	assign routers__send__yum[10][5+:1] = routers__recv__yum[9][3+:1];
	assign routers__send__yum[10][4+:1] = routers__recv__yum[9][2+:1];
	assign recv_adp__recv__msg[9] = recv__msg[1435+:205];
	assign recv__rdy[7+:1] = recv_adp__recv__rdy[9];
	assign recv_adp__recv__val[9] = recv__val[7+:1];
	assign routers__recv__en[9][0+:1] = recv_adp__send__en[9];
	assign routers__recv__msg[9][0+:205] = recv_adp__send__msg[9];
	assign recv_adp__send__yum[9][1+:1] = routers__recv__yum[9][1+:1];
	assign recv_adp__send__yum[9][0+:1] = routers__recv__yum[9][0+:1];
	assign send_adp__recv__en[9] = routers__send__en[9][0+:1];
	assign send_adp__recv__msg[9] = routers__send__msg[9][0+:205];
	assign routers__send__yum[9][1+:1] = send_adp__recv__yum[9][1+:1];
	assign routers__send__yum[9][0+:1] = send_adp__recv__yum[9][0+:1];
	assign send__msg[1435+:205] = send_adp__send__msg[9];
	assign send_adp__send__rdy[9] = send__rdy[7+:1];
	assign send__val[7+:1] = send_adp__send__val[9];
	assign routers__recv__en[11][2+:1] = routers__send__en[10][1+:1];
	assign routers__recv__msg[11][410+:205] = routers__send__msg[10][205+:205];
	assign routers__send__yum[10][3+:1] = routers__recv__yum[11][5+:1];
	assign routers__send__yum[10][2+:1] = routers__recv__yum[11][4+:1];
	assign routers__recv__en[10][1+:1] = routers__send__en[11][2+:1];
	assign routers__recv__msg[10][205+:205] = routers__send__msg[11][410+:205];
	assign routers__send__yum[11][5+:1] = routers__recv__yum[10][3+:1];
	assign routers__send__yum[11][4+:1] = routers__recv__yum[10][2+:1];
	assign recv_adp__recv__msg[10] = recv__msg[1230+:205];
	assign recv__rdy[6+:1] = recv_adp__recv__rdy[10];
	assign recv_adp__recv__val[10] = recv__val[6+:1];
	assign routers__recv__en[10][0+:1] = recv_adp__send__en[10];
	assign routers__recv__msg[10][0+:205] = recv_adp__send__msg[10];
	assign recv_adp__send__yum[10][1+:1] = routers__recv__yum[10][1+:1];
	assign recv_adp__send__yum[10][0+:1] = routers__recv__yum[10][0+:1];
	assign send_adp__recv__en[10] = routers__send__en[10][0+:1];
	assign send_adp__recv__msg[10] = routers__send__msg[10][0+:205];
	assign routers__send__yum[10][1+:1] = send_adp__recv__yum[10][1+:1];
	assign routers__send__yum[10][0+:1] = send_adp__recv__yum[10][0+:1];
	assign send__msg[1230+:205] = send_adp__send__msg[10];
	assign send_adp__send__rdy[10] = send__rdy[6+:1];
	assign send__val[6+:1] = send_adp__send__val[10];
	assign routers__recv__en[12][2+:1] = routers__send__en[11][1+:1];
	assign routers__recv__msg[12][410+:205] = routers__send__msg[11][205+:205];
	assign routers__send__yum[11][3+:1] = routers__recv__yum[12][5+:1];
	assign routers__send__yum[11][2+:1] = routers__recv__yum[12][4+:1];
	assign routers__recv__en[11][1+:1] = routers__send__en[12][2+:1];
	assign routers__recv__msg[11][205+:205] = routers__send__msg[12][410+:205];
	assign routers__send__yum[12][5+:1] = routers__recv__yum[11][3+:1];
	assign routers__send__yum[12][4+:1] = routers__recv__yum[11][2+:1];
	assign recv_adp__recv__msg[11] = recv__msg[1025+:205];
	assign recv__rdy[5+:1] = recv_adp__recv__rdy[11];
	assign recv_adp__recv__val[11] = recv__val[5+:1];
	assign routers__recv__en[11][0+:1] = recv_adp__send__en[11];
	assign routers__recv__msg[11][0+:205] = recv_adp__send__msg[11];
	assign recv_adp__send__yum[11][1+:1] = routers__recv__yum[11][1+:1];
	assign recv_adp__send__yum[11][0+:1] = routers__recv__yum[11][0+:1];
	assign send_adp__recv__en[11] = routers__send__en[11][0+:1];
	assign send_adp__recv__msg[11] = routers__send__msg[11][0+:205];
	assign routers__send__yum[11][1+:1] = send_adp__recv__yum[11][1+:1];
	assign routers__send__yum[11][0+:1] = send_adp__recv__yum[11][0+:1];
	assign send__msg[1025+:205] = send_adp__send__msg[11];
	assign send_adp__send__rdy[11] = send__rdy[5+:1];
	assign send__val[5+:1] = send_adp__send__val[11];
	assign routers__recv__en[13][2+:1] = routers__send__en[12][1+:1];
	assign routers__recv__msg[13][410+:205] = routers__send__msg[12][205+:205];
	assign routers__send__yum[12][3+:1] = routers__recv__yum[13][5+:1];
	assign routers__send__yum[12][2+:1] = routers__recv__yum[13][4+:1];
	assign routers__recv__en[12][1+:1] = routers__send__en[13][2+:1];
	assign routers__recv__msg[12][205+:205] = routers__send__msg[13][410+:205];
	assign routers__send__yum[13][5+:1] = routers__recv__yum[12][3+:1];
	assign routers__send__yum[13][4+:1] = routers__recv__yum[12][2+:1];
	assign recv_adp__recv__msg[12] = recv__msg[820+:205];
	assign recv__rdy[4+:1] = recv_adp__recv__rdy[12];
	assign recv_adp__recv__val[12] = recv__val[4+:1];
	assign routers__recv__en[12][0+:1] = recv_adp__send__en[12];
	assign routers__recv__msg[12][0+:205] = recv_adp__send__msg[12];
	assign recv_adp__send__yum[12][1+:1] = routers__recv__yum[12][1+:1];
	assign recv_adp__send__yum[12][0+:1] = routers__recv__yum[12][0+:1];
	assign send_adp__recv__en[12] = routers__send__en[12][0+:1];
	assign send_adp__recv__msg[12] = routers__send__msg[12][0+:205];
	assign routers__send__yum[12][1+:1] = send_adp__recv__yum[12][1+:1];
	assign routers__send__yum[12][0+:1] = send_adp__recv__yum[12][0+:1];
	assign send__msg[820+:205] = send_adp__send__msg[12];
	assign send_adp__send__rdy[12] = send__rdy[4+:1];
	assign send__val[4+:1] = send_adp__send__val[12];
	assign routers__recv__en[14][2+:1] = routers__send__en[13][1+:1];
	assign routers__recv__msg[14][410+:205] = routers__send__msg[13][205+:205];
	assign routers__send__yum[13][3+:1] = routers__recv__yum[14][5+:1];
	assign routers__send__yum[13][2+:1] = routers__recv__yum[14][4+:1];
	assign routers__recv__en[13][1+:1] = routers__send__en[14][2+:1];
	assign routers__recv__msg[13][205+:205] = routers__send__msg[14][410+:205];
	assign routers__send__yum[14][5+:1] = routers__recv__yum[13][3+:1];
	assign routers__send__yum[14][4+:1] = routers__recv__yum[13][2+:1];
	assign recv_adp__recv__msg[13] = recv__msg[615+:205];
	assign recv__rdy[3+:1] = recv_adp__recv__rdy[13];
	assign recv_adp__recv__val[13] = recv__val[3+:1];
	assign routers__recv__en[13][0+:1] = recv_adp__send__en[13];
	assign routers__recv__msg[13][0+:205] = recv_adp__send__msg[13];
	assign recv_adp__send__yum[13][1+:1] = routers__recv__yum[13][1+:1];
	assign recv_adp__send__yum[13][0+:1] = routers__recv__yum[13][0+:1];
	assign send_adp__recv__en[13] = routers__send__en[13][0+:1];
	assign send_adp__recv__msg[13] = routers__send__msg[13][0+:205];
	assign routers__send__yum[13][1+:1] = send_adp__recv__yum[13][1+:1];
	assign routers__send__yum[13][0+:1] = send_adp__recv__yum[13][0+:1];
	assign send__msg[615+:205] = send_adp__send__msg[13];
	assign send_adp__send__rdy[13] = send__rdy[3+:1];
	assign send__val[3+:1] = send_adp__send__val[13];
	assign routers__recv__en[15][2+:1] = routers__send__en[14][1+:1];
	assign routers__recv__msg[15][410+:205] = routers__send__msg[14][205+:205];
	assign routers__send__yum[14][3+:1] = routers__recv__yum[15][5+:1];
	assign routers__send__yum[14][2+:1] = routers__recv__yum[15][4+:1];
	assign routers__recv__en[14][1+:1] = routers__send__en[15][2+:1];
	assign routers__recv__msg[14][205+:205] = routers__send__msg[15][410+:205];
	assign routers__send__yum[15][5+:1] = routers__recv__yum[14][3+:1];
	assign routers__send__yum[15][4+:1] = routers__recv__yum[14][2+:1];
	assign recv_adp__recv__msg[14] = recv__msg[410+:205];
	assign recv__rdy[2+:1] = recv_adp__recv__rdy[14];
	assign recv_adp__recv__val[14] = recv__val[2+:1];
	assign routers__recv__en[14][0+:1] = recv_adp__send__en[14];
	assign routers__recv__msg[14][0+:205] = recv_adp__send__msg[14];
	assign recv_adp__send__yum[14][1+:1] = routers__recv__yum[14][1+:1];
	assign recv_adp__send__yum[14][0+:1] = routers__recv__yum[14][0+:1];
	assign send_adp__recv__en[14] = routers__send__en[14][0+:1];
	assign send_adp__recv__msg[14] = routers__send__msg[14][0+:205];
	assign routers__send__yum[14][1+:1] = send_adp__recv__yum[14][1+:1];
	assign routers__send__yum[14][0+:1] = send_adp__recv__yum[14][0+:1];
	assign send__msg[410+:205] = send_adp__send__msg[14];
	assign send_adp__send__rdy[14] = send__rdy[2+:1];
	assign send__val[2+:1] = send_adp__send__val[14];
	assign routers__recv__en[16][2+:1] = routers__send__en[15][1+:1];
	assign routers__recv__msg[16][410+:205] = routers__send__msg[15][205+:205];
	assign routers__send__yum[15][3+:1] = routers__recv__yum[16][5+:1];
	assign routers__send__yum[15][2+:1] = routers__recv__yum[16][4+:1];
	assign routers__recv__en[15][1+:1] = routers__send__en[16][2+:1];
	assign routers__recv__msg[15][205+:205] = routers__send__msg[16][410+:205];
	assign routers__send__yum[16][5+:1] = routers__recv__yum[15][3+:1];
	assign routers__send__yum[16][4+:1] = routers__recv__yum[15][2+:1];
	assign recv_adp__recv__msg[15] = recv__msg[205+:205];
	assign recv__rdy[1+:1] = recv_adp__recv__rdy[15];
	assign recv_adp__recv__val[15] = recv__val[1+:1];
	assign routers__recv__en[15][0+:1] = recv_adp__send__en[15];
	assign routers__recv__msg[15][0+:205] = recv_adp__send__msg[15];
	assign recv_adp__send__yum[15][1+:1] = routers__recv__yum[15][1+:1];
	assign recv_adp__send__yum[15][0+:1] = routers__recv__yum[15][0+:1];
	assign send_adp__recv__en[15] = routers__send__en[15][0+:1];
	assign send_adp__recv__msg[15] = routers__send__msg[15][0+:205];
	assign routers__send__yum[15][1+:1] = send_adp__recv__yum[15][1+:1];
	assign routers__send__yum[15][0+:1] = send_adp__recv__yum[15][0+:1];
	assign send__msg[205+:205] = send_adp__send__msg[15];
	assign send_adp__send__rdy[15] = send__rdy[1+:1];
	assign send__val[1+:1] = send_adp__send__val[15];
	assign routers__recv__en[0][2+:1] = routers__send__en[16][1+:1];
	assign routers__recv__msg[0][410+:205] = routers__send__msg[16][205+:205];
	assign routers__send__yum[16][3+:1] = routers__recv__yum[0][5+:1];
	assign routers__send__yum[16][2+:1] = routers__recv__yum[0][4+:1];
	assign routers__recv__en[16][1+:1] = routers__send__en[0][2+:1];
	assign routers__recv__msg[16][205+:205] = routers__send__msg[0][410+:205];
	assign routers__send__yum[0][5+:1] = routers__recv__yum[16][3+:1];
	assign routers__send__yum[0][4+:1] = routers__recv__yum[16][2+:1];
	assign recv_adp__recv__msg[16] = recv__msg[0+:205];
	assign recv__rdy[0+:1] = recv_adp__recv__rdy[16];
	assign recv_adp__recv__val[16] = recv__val[0+:1];
	assign routers__recv__en[16][0+:1] = recv_adp__send__en[16];
	assign routers__recv__msg[16][0+:205] = recv_adp__send__msg[16];
	assign recv_adp__send__yum[16][1+:1] = routers__recv__yum[16][1+:1];
	assign recv_adp__send__yum[16][0+:1] = routers__recv__yum[16][0+:1];
	assign send_adp__recv__en[16] = routers__send__en[16][0+:1];
	assign send_adp__recv__msg[16] = routers__send__msg[16][0+:205];
	assign routers__send__yum[16][1+:1] = send_adp__recv__yum[16][1+:1];
	assign routers__send__yum[16][0+:1] = send_adp__recv__yum[16][0+:1];
	assign send__msg[0+:205] = send_adp__send__msg[16];
	assign send_adp__send__rdy[16] = send__rdy[0+:1];
	assign send__val[0+:1] = send_adp__send__val[16];
	initial _sv2v_0 = 0;
endmodule
module ChannelRTL__1cae882d8ebcdad9 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	assign send__msg = recv__msg;
	assign recv__rdy = send__rdy;
	assign send__val = recv__val;
endmodule
module RegisterFile__8dcadf644168761b (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [6:0] raddr;
	output reg [18:0] rdata;
	input wire [0:0] reset;
	input wire [6:0] waddr;
	input wire [18:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [18:0] regs [0:127];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 19+:19] = regs[raddr[sv2v_cast_1(i) * 7+:7]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 7+:7]] <= wdata[sv2v_cast_1(i) * 19+:19];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module DataMemWrapperRTL__2fbfa40b6d07dce6 (
	clk,
	reset,
	recv_rd__msg,
	recv_rd__rdy,
	recv_rd__val,
	recv_wr__msg,
	recv_wr__rdy,
	recv_wr__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv_rd__msg;
	output wire [0:0] recv_rd__rdy;
	input wire [0:0] recv_rd__val;
	input wire [40:0] recv_wr__msg;
	output wire [0:0] recv_wr__rdy;
	input wire [0:0] recv_wr__val;
	output reg [40:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [7:0] __const__per_bank_data_mem_size_at_request_memory = 8'd128;
	wire [0:0] channel_rd__clk;
	wire [0:0] channel_rd__reset;
	wire [40:0] channel_rd__recv__msg;
	wire [0:0] channel_rd__recv__rdy;
	wire [0:0] channel_rd__recv__val;
	wire [40:0] channel_rd__send__msg;
	reg [0:0] channel_rd__send__rdy;
	wire [0:0] channel_rd__send__val;
	ChannelRTL__1cae882d8ebcdad9 channel_rd(
		.clk(channel_rd__clk),
		.reset(channel_rd__reset),
		.recv__msg(channel_rd__recv__msg),
		.recv__rdy(channel_rd__recv__rdy),
		.recv__val(channel_rd__recv__val),
		.send__msg(channel_rd__send__msg),
		.send__rdy(channel_rd__send__rdy),
		.send__val(channel_rd__send__val)
	);
	wire [0:0] channel_wr__clk;
	wire [0:0] channel_wr__reset;
	wire [40:0] channel_wr__recv__msg;
	wire [0:0] channel_wr__recv__rdy;
	wire [0:0] channel_wr__recv__val;
	wire [40:0] channel_wr__send__msg;
	reg [0:0] channel_wr__send__rdy;
	wire [0:0] channel_wr__send__val;
	ChannelRTL__1cae882d8ebcdad9 channel_wr(
		.clk(channel_wr__clk),
		.reset(channel_wr__reset),
		.recv__msg(channel_wr__recv__msg),
		.recv__rdy(channel_wr__recv__rdy),
		.recv__val(channel_wr__recv__val),
		.send__msg(channel_wr__send__msg),
		.send__rdy(channel_wr__send__rdy),
		.send__val(channel_wr__send__val)
	);
	wire [0:0] memory__clk;
	reg [6:0] memory__raddr;
	wire [18:0] memory__rdata;
	wire [0:0] memory__reset;
	reg [6:0] memory__waddr;
	reg [18:0] memory__wdata;
	reg [0:0] memory__wen;
	RegisterFile__8dcadf644168761b memory(
		.clk(memory__clk),
		.raddr(memory__raddr),
		.rdata(memory__rdata),
		.reset(memory__reset),
		.waddr(memory__waddr),
		.wdata(memory__wdata),
		.wen(memory__wen)
	);
	always @(*) begin : compose_send_msg
		if (_sv2v_0)
			;
		send__msg = 41'h00000000000;
		if (channel_rd__send__val) begin
			send__msg[40-:2] = channel_rd__send__msg[37-:2];
			send__msg[38-:3] = channel_rd__send__msg[40-:3];
			send__msg[35-:8] = channel_rd__send__msg[35-:8];
			send__msg[27-:19] = memory__rdata[1'd0 * 19+:19];
			send__msg[8] = channel_rd__send__msg[8];
			send__msg[7-:5] = channel_rd__send__msg[7-:5];
			send__msg[2-:3] = channel_rd__send__msg[2-:3];
		end
	end
	always @(*) begin : notify_channel_rdy
		if (_sv2v_0)
			;
		channel_rd__send__rdy = send__rdy;
		channel_wr__send__rdy = 1'd1;
	end
	always @(*) begin : notify_send_val
		if (_sv2v_0)
			;
		send__val = channel_rd__send__val;
	end
	function automatic [6:0] sv2v_cast_7;
		input reg [6:0] inp;
		sv2v_cast_7 = inp;
	endfunction
	always @(*) begin : request_memory
		if (_sv2v_0)
			;
		memory__wen[1'd0+:1] = 1'd0;
		memory__raddr[1'd0 * 7+:7] = 7'd0;
		memory__waddr[1'd0 * 7+:7] = 7'd0;
		memory__wdata[1'd0 * 19+:19] = 19'h00000;
		if (channel_rd__send__val)
			memory__raddr[1'd0 * 7+:7] = sv2v_cast_7(channel_rd__send__msg[35-:8] % __const__per_bank_data_mem_size_at_request_memory);
		if (channel_wr__send__val) begin
			memory__waddr[1'd0 * 7+:7] = sv2v_cast_7(channel_wr__send__msg[35-:8] % __const__per_bank_data_mem_size_at_request_memory);
			memory__wdata[1'd0 * 19+:19] = channel_wr__send__msg[27-:19];
			memory__wen[1'd0+:1] = 1'd1;
		end
	end
	assign memory__clk = clk;
	assign memory__reset = reset;
	assign channel_rd__clk = clk;
	assign channel_rd__reset = reset;
	assign channel_wr__clk = clk;
	assign channel_wr__reset = reset;
	assign channel_rd__recv__msg = recv_rd__msg;
	assign recv_rd__rdy = channel_rd__recv__rdy;
	assign channel_rd__recv__val = recv_rd__val;
	assign channel_wr__recv__msg = recv_wr__msg;
	assign recv_wr__rdy = channel_wr__recv__rdy;
	assign channel_wr__recv__val = recv_wr__val;
	initial _sv2v_0 = 0;
endmodule
module Mux__Type_MemAccessPacket_8_3_256__edcc3518e863b15b__ninputs_2 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [81:0] in_;
	output reg [40:0] out;
	input wire [0:0] reset;
	input wire [0:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(1 - sel) * 41+:41];
	end
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__661375b61fa4cc30 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [40:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [40:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [40:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 41+:41] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 41+:41];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module BypassQueueDpathRTL__c442d95e8498cfa3 (
	clk,
	mux_sel,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] mux_sel;
	input wire [0:0] raddr;
	input wire [40:0] recv_msg;
	input wire [0:0] reset;
	output wire [40:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] mux__clk;
	wire [81:0] mux__in_;
	wire [40:0] mux__out;
	wire [0:0] mux__reset;
	wire [0:0] mux__sel;
	Mux__Type_MemAccessPacket_8_3_256__edcc3518e863b15b__ninputs_2 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [40:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [40:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__661375b61fa4cc30 rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:41] = recv_msg;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign mux__sel = mux_sel;
	assign mux__in_[41+:41] = rf__rdata[0+:41];
	assign mux__in_[0+:41] = recv_msg;
	assign send_msg = mux__out;
endmodule
module BypassQueueRTL__c442d95e8498cfa3 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__mux_sel;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	BypassQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.mux_sel(ctrl__mux_sel),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__mux_sel;
	wire [0:0] dpath__raddr;
	wire [40:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [40:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	BypassQueueDpathRTL__c442d95e8498cfa3 dpath(
		.clk(dpath__clk),
		.mux_sel(dpath__mux_sel),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign dpath__mux_sel = ctrl__mux_sel;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign count = ctrl__count;
	assign dpath__recv_msg = recv__msg;
	assign send__msg = dpath__send_msg;
endmodule
module InputUnitRTL__a396f0eee24da241 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queue__clk;
	wire [1:0] queue__count;
	wire [0:0] queue__reset;
	wire [40:0] queue__recv__msg;
	wire [0:0] queue__recv__rdy;
	wire [0:0] queue__recv__val;
	wire [40:0] queue__send__msg;
	wire [0:0] queue__send__rdy;
	wire [0:0] queue__send__val;
	BypassQueueRTL__c442d95e8498cfa3 queue(
		.clk(queue__clk),
		.count(queue__count),
		.reset(queue__reset),
		.recv__msg(queue__recv__msg),
		.recv__rdy(queue__recv__rdy),
		.recv__val(queue__recv__val),
		.send__msg(queue__send__msg),
		.send__rdy(queue__send__rdy),
		.send__val(queue__send__val)
	);
	assign queue__clk = clk;
	assign queue__reset = reset;
	assign queue__recv__msg = recv__msg;
	assign recv__rdy = queue__recv__rdy;
	assign queue__recv__val = recv__val;
	assign send__msg = queue__send__msg;
	assign queue__send__rdy = send__rdy;
	assign send__val = queue__send__val;
endmodule
module OutputUnitRTL__7bccb92974d6f14a (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	assign send__msg = recv__msg;
	assign recv__rdy = send__rdy;
	assign send__val = recv__val;
endmodule
module XbarRouteUnitRTL__c10e2f70a9924864 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [122:0] send__msg;
	input wire [2:0] send__rdy;
	output reg [2:0] send__val;
	localparam [1:0] __const__num_outports_at_up_ru_routing = 2'd3;
	reg [1:0] out_dir;
	wire [2:0] send_val;
	always @(*) begin : up_ru_recv_rdy
		if (_sv2v_0)
			;
		recv__rdy = send__rdy[2 - out_dir+:1] > 1'd0;
	end
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : up_ru_routing
		if (_sv2v_0)
			;
		out_dir = recv__msg[37-:2];
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_up_ru_routing; i = i + 1'd1)
				send__val[2 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		if (recv__val)
			send__val[2 - out_dir+:1] = 1'd1;
	end
	assign send__msg[82+:41] = recv__msg;
	assign send_val[0:0] = send__val[2+:1];
	assign send__msg[41+:41] = recv__msg;
	assign send_val[1:1] = send__val[1+:1];
	assign send__msg[0+:41] = recv__msg;
	assign send_val[2:2] = send__val[0+:1];
	initial _sv2v_0 = 0;
endmodule
module RegEnRst__Type_Bits8__reset_value_1 (
	clk,
	en,
	in_,
	out,
	reset
);
	input wire [0:0] clk;
	input wire [0:0] en;
	input wire [7:0] in_;
	output reg [7:0] out;
	input wire [0:0] reset;
	localparam [0:0] __const__reset_value_at_up_regenrst = 1'd1;
	function automatic [7:0] sv2v_cast_8;
		input reg [7:0] inp;
		sv2v_cast_8 = inp;
	endfunction
	always @(posedge clk) begin : up_regenrst
		if (reset)
			out <= sv2v_cast_8(__const__reset_value_at_up_regenrst);
		else if (en)
			out <= in_;
	end
endmodule
module RoundRobinArbiterEn__nreqs_8 (
	clk,
	en,
	grants,
	reqs,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] en;
	output reg [7:0] grants;
	input wire [7:0] reqs;
	input wire [0:0] reset;
	localparam [3:0] __const__nreqs_at_comb_reqs_int = 4'd8;
	localparam [4:0] __const__nreqsX2_at_comb_reqs_int = 5'd16;
	localparam [3:0] __const__nreqs_at_comb_grants = 4'd8;
	localparam [3:0] __const__nreqs_at_comb_priority_int = 4'd8;
	localparam [4:0] __const__nreqsX2_at_comb_priority_int = 5'd16;
	localparam [4:0] __const__nreqsX2_at_comb_kills = 5'd16;
	localparam [4:0] __const__nreqsX2_at_comb_grants_int = 5'd16;
	reg [15:0] grants_int;
	reg [16:0] kills;
	reg [0:0] priority_en;
	reg [15:0] priority_int;
	reg [15:0] reqs_int;
	wire [0:0] priority_reg__clk;
	wire [0:0] priority_reg__en;
	wire [7:0] priority_reg__in_;
	wire [7:0] priority_reg__out;
	wire [0:0] priority_reg__reset;
	RegEnRst__Type_Bits8__reset_value_1 priority_reg(
		.clk(priority_reg__clk),
		.en(priority_reg__en),
		.in_(priority_reg__in_),
		.out(priority_reg__out),
		.reset(priority_reg__reset)
	);
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : comb_grants
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqs_at_comb_grants; i = i + 1'd1)
				grants[sv2v_cast_3(i)] = grants_int[sv2v_cast_4(i)] | grants_int[__const__nreqs_at_comb_grants + sv2v_cast_4(i)];
		end
	end
	function automatic [4:0] sv2v_cast_5;
		input reg [4:0] inp;
		sv2v_cast_5 = inp;
	endfunction
	always @(*) begin : comb_grants_int
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_grants_int; i = i + 1'd1)
				if (priority_int[sv2v_cast_4(i)])
					grants_int[sv2v_cast_4(i)] = reqs_int[sv2v_cast_4(i)];
				else
					grants_int[sv2v_cast_4(i)] = ~kills[sv2v_cast_5(i)] & reqs_int[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : comb_kills
		if (_sv2v_0)
			;
		kills[5'd0] = 1'd1;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_kills; i = i + 1'd1)
				if (priority_int[sv2v_cast_4(i)])
					kills[sv2v_cast_5(i) + 5'd1] = reqs_int[sv2v_cast_4(i)];
				else
					kills[sv2v_cast_5(i) + 5'd1] = kills[sv2v_cast_5(i)] | (~kills[sv2v_cast_5(i)] & reqs_int[sv2v_cast_4(i)]);
		end
	end
	always @(*) begin : comb_priority_en
		if (_sv2v_0)
			;
		priority_en = (grants != 8'd0) & en;
	end
	always @(*) begin : comb_priority_int
		if (_sv2v_0)
			;
		priority_int[4'd7:4'd0] = priority_reg__out;
		priority_int[4'd15:__const__nreqs_at_comb_priority_int] = 8'd0;
	end
	always @(*) begin : comb_reqs_int
		if (_sv2v_0)
			;
		reqs_int[4'd7:4'd0] = reqs;
		reqs_int[4'd15:__const__nreqs_at_comb_reqs_int] = reqs;
	end
	assign priority_reg__clk = clk;
	assign priority_reg__reset = reset;
	assign priority_reg__en = priority_en;
	assign priority_reg__in_[7:1] = grants[6:0];
	assign priority_reg__in_[0:0] = grants[7:7];
	initial _sv2v_0 = 0;
endmodule
module Encoder__in_nbits_8__out_nbits_3 (
	clk,
	in_,
	out,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [7:0] in_;
	output reg [2:0] out;
	input wire [0:0] reset;
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : encode
		if (_sv2v_0)
			;
		out = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < 4'd8; i = i + 1'd1)
				if (in_[sv2v_cast_3(i)])
					out = sv2v_cast_3(i);
		end
	end
	initial _sv2v_0 = 0;
endmodule
module Mux__Type_MemAccessPacket_8_3_256__edcc3518e863b15b__ninputs_8 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [327:0] in_;
	output reg [40:0] out;
	input wire [0:0] reset;
	input wire [2:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(7 - sel) * 41+:41];
	end
	initial _sv2v_0 = 0;
endmodule
module SwitchUnitRTL__9c1eaf0258045ad0 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [327:0] recv__msg;
	output reg [7:0] recv__rdy;
	input wire [7:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [3:0] __const__num_inports_at_up_get_en = 4'd8;
	wire [0:0] arbiter__clk;
	wire [0:0] arbiter__en;
	wire [7:0] arbiter__grants;
	wire [7:0] arbiter__reqs;
	wire [0:0] arbiter__reset;
	RoundRobinArbiterEn__nreqs_8 arbiter(
		.clk(arbiter__clk),
		.en(arbiter__en),
		.grants(arbiter__grants),
		.reqs(arbiter__reqs),
		.reset(arbiter__reset)
	);
	wire [0:0] encoder__clk;
	wire [7:0] encoder__in_;
	wire [2:0] encoder__out;
	wire [0:0] encoder__reset;
	Encoder__in_nbits_8__out_nbits_3 encoder(
		.clk(encoder__clk),
		.in_(encoder__in_),
		.out(encoder__out),
		.reset(encoder__reset)
	);
	wire [0:0] mux__clk;
	wire [327:0] mux__in_;
	wire [40:0] mux__out;
	wire [0:0] mux__reset;
	wire [2:0] mux__sel;
	Mux__Type_MemAccessPacket_8_3_256__edcc3518e863b15b__ninputs_8 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : up_get_en
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_up_get_en; i = i + 1'd1)
				recv__rdy[7 - sv2v_cast_3(i)+:1] = send__rdy & (mux__sel == sv2v_cast_3(i));
		end
	end
	always @(*) begin : up_send_val
		if (_sv2v_0)
			;
		send__val = arbiter__grants > 8'd0;
	end
	assign arbiter__clk = clk;
	assign arbiter__reset = reset;
	assign arbiter__en = 1'd1;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign send__msg = mux__out;
	assign encoder__clk = clk;
	assign encoder__reset = reset;
	assign encoder__in_ = arbiter__grants;
	assign mux__sel = encoder__out;
	assign arbiter__reqs[0:0] = recv__val[7+:1];
	assign mux__in_[287+:41] = recv__msg[287+:41];
	assign arbiter__reqs[1:1] = recv__val[6+:1];
	assign mux__in_[246+:41] = recv__msg[246+:41];
	assign arbiter__reqs[2:2] = recv__val[5+:1];
	assign mux__in_[205+:41] = recv__msg[205+:41];
	assign arbiter__reqs[3:3] = recv__val[4+:1];
	assign mux__in_[164+:41] = recv__msg[164+:41];
	assign arbiter__reqs[4:4] = recv__val[3+:1];
	assign mux__in_[123+:41] = recv__msg[123+:41];
	assign arbiter__reqs[5:5] = recv__val[2+:1];
	assign mux__in_[82+:41] = recv__msg[82+:41];
	assign arbiter__reqs[6:6] = recv__val[1+:1];
	assign mux__in_[41+:41] = recv__msg[41+:41];
	assign arbiter__reqs[7:7] = recv__val[0+:1];
	assign mux__in_[0+:41] = recv__msg[0+:41];
	initial _sv2v_0 = 0;
endmodule
module XbarBypassQueueRTL__ae1d45679295071e (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [327:0] recv__msg;
	output wire [7:0] recv__rdy;
	input wire [7:0] recv__val;
	output wire [122:0] send__msg;
	input wire [2:0] send__rdy;
	output wire [2:0] send__val;
	wire [0:0] input_units__clk [0:7];
	wire [0:0] input_units__reset [0:7];
	wire [40:0] input_units__recv__msg [0:7];
	wire [0:0] input_units__recv__rdy [0:7];
	wire [0:0] input_units__recv__val [0:7];
	wire [40:0] input_units__send__msg [0:7];
	wire [0:0] input_units__send__rdy [0:7];
	wire [0:0] input_units__send__val [0:7];
	InputUnitRTL__a396f0eee24da241 input_units__0(
		.clk(input_units__clk[0]),
		.reset(input_units__reset[0]),
		.recv__msg(input_units__recv__msg[0]),
		.recv__rdy(input_units__recv__rdy[0]),
		.recv__val(input_units__recv__val[0]),
		.send__msg(input_units__send__msg[0]),
		.send__rdy(input_units__send__rdy[0]),
		.send__val(input_units__send__val[0])
	);
	InputUnitRTL__a396f0eee24da241 input_units__1(
		.clk(input_units__clk[1]),
		.reset(input_units__reset[1]),
		.recv__msg(input_units__recv__msg[1]),
		.recv__rdy(input_units__recv__rdy[1]),
		.recv__val(input_units__recv__val[1]),
		.send__msg(input_units__send__msg[1]),
		.send__rdy(input_units__send__rdy[1]),
		.send__val(input_units__send__val[1])
	);
	InputUnitRTL__a396f0eee24da241 input_units__2(
		.clk(input_units__clk[2]),
		.reset(input_units__reset[2]),
		.recv__msg(input_units__recv__msg[2]),
		.recv__rdy(input_units__recv__rdy[2]),
		.recv__val(input_units__recv__val[2]),
		.send__msg(input_units__send__msg[2]),
		.send__rdy(input_units__send__rdy[2]),
		.send__val(input_units__send__val[2])
	);
	InputUnitRTL__a396f0eee24da241 input_units__3(
		.clk(input_units__clk[3]),
		.reset(input_units__reset[3]),
		.recv__msg(input_units__recv__msg[3]),
		.recv__rdy(input_units__recv__rdy[3]),
		.recv__val(input_units__recv__val[3]),
		.send__msg(input_units__send__msg[3]),
		.send__rdy(input_units__send__rdy[3]),
		.send__val(input_units__send__val[3])
	);
	InputUnitRTL__a396f0eee24da241 input_units__4(
		.clk(input_units__clk[4]),
		.reset(input_units__reset[4]),
		.recv__msg(input_units__recv__msg[4]),
		.recv__rdy(input_units__recv__rdy[4]),
		.recv__val(input_units__recv__val[4]),
		.send__msg(input_units__send__msg[4]),
		.send__rdy(input_units__send__rdy[4]),
		.send__val(input_units__send__val[4])
	);
	InputUnitRTL__a396f0eee24da241 input_units__5(
		.clk(input_units__clk[5]),
		.reset(input_units__reset[5]),
		.recv__msg(input_units__recv__msg[5]),
		.recv__rdy(input_units__recv__rdy[5]),
		.recv__val(input_units__recv__val[5]),
		.send__msg(input_units__send__msg[5]),
		.send__rdy(input_units__send__rdy[5]),
		.send__val(input_units__send__val[5])
	);
	InputUnitRTL__a396f0eee24da241 input_units__6(
		.clk(input_units__clk[6]),
		.reset(input_units__reset[6]),
		.recv__msg(input_units__recv__msg[6]),
		.recv__rdy(input_units__recv__rdy[6]),
		.recv__val(input_units__recv__val[6]),
		.send__msg(input_units__send__msg[6]),
		.send__rdy(input_units__send__rdy[6]),
		.send__val(input_units__send__val[6])
	);
	InputUnitRTL__a396f0eee24da241 input_units__7(
		.clk(input_units__clk[7]),
		.reset(input_units__reset[7]),
		.recv__msg(input_units__recv__msg[7]),
		.recv__rdy(input_units__recv__rdy[7]),
		.recv__val(input_units__recv__val[7]),
		.send__msg(input_units__send__msg[7]),
		.send__rdy(input_units__send__rdy[7]),
		.send__val(input_units__send__val[7])
	);
	wire [0:0] output_units__clk [0:2];
	wire [0:0] output_units__reset [0:2];
	wire [40:0] output_units__recv__msg [0:2];
	wire [0:0] output_units__recv__rdy [0:2];
	wire [0:0] output_units__recv__val [0:2];
	wire [40:0] output_units__send__msg [0:2];
	wire [0:0] output_units__send__rdy [0:2];
	wire [0:0] output_units__send__val [0:2];
	OutputUnitRTL__7bccb92974d6f14a output_units__0(
		.clk(output_units__clk[0]),
		.reset(output_units__reset[0]),
		.recv__msg(output_units__recv__msg[0]),
		.recv__rdy(output_units__recv__rdy[0]),
		.recv__val(output_units__recv__val[0]),
		.send__msg(output_units__send__msg[0]),
		.send__rdy(output_units__send__rdy[0]),
		.send__val(output_units__send__val[0])
	);
	OutputUnitRTL__7bccb92974d6f14a output_units__1(
		.clk(output_units__clk[1]),
		.reset(output_units__reset[1]),
		.recv__msg(output_units__recv__msg[1]),
		.recv__rdy(output_units__recv__rdy[1]),
		.recv__val(output_units__recv__val[1]),
		.send__msg(output_units__send__msg[1]),
		.send__rdy(output_units__send__rdy[1]),
		.send__val(output_units__send__val[1])
	);
	OutputUnitRTL__7bccb92974d6f14a output_units__2(
		.clk(output_units__clk[2]),
		.reset(output_units__reset[2]),
		.recv__msg(output_units__recv__msg[2]),
		.recv__rdy(output_units__recv__rdy[2]),
		.recv__val(output_units__recv__val[2]),
		.send__msg(output_units__send__msg[2]),
		.send__rdy(output_units__send__rdy[2]),
		.send__val(output_units__send__val[2])
	);
	wire [0:0] route_units__clk [0:7];
	wire [0:0] route_units__reset [0:7];
	wire [40:0] route_units__recv__msg [0:7];
	wire [0:0] route_units__recv__rdy [0:7];
	wire [0:0] route_units__recv__val [0:7];
	wire [122:0] route_units__send__msg [0:7];
	wire [2:0] route_units__send__rdy [0:7];
	wire [2:0] route_units__send__val [0:7];
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__0(
		.clk(route_units__clk[0]),
		.reset(route_units__reset[0]),
		.recv__msg(route_units__recv__msg[0]),
		.recv__rdy(route_units__recv__rdy[0]),
		.recv__val(route_units__recv__val[0]),
		.send__msg(route_units__send__msg[0]),
		.send__rdy(route_units__send__rdy[0]),
		.send__val(route_units__send__val[0])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__1(
		.clk(route_units__clk[1]),
		.reset(route_units__reset[1]),
		.recv__msg(route_units__recv__msg[1]),
		.recv__rdy(route_units__recv__rdy[1]),
		.recv__val(route_units__recv__val[1]),
		.send__msg(route_units__send__msg[1]),
		.send__rdy(route_units__send__rdy[1]),
		.send__val(route_units__send__val[1])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__2(
		.clk(route_units__clk[2]),
		.reset(route_units__reset[2]),
		.recv__msg(route_units__recv__msg[2]),
		.recv__rdy(route_units__recv__rdy[2]),
		.recv__val(route_units__recv__val[2]),
		.send__msg(route_units__send__msg[2]),
		.send__rdy(route_units__send__rdy[2]),
		.send__val(route_units__send__val[2])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__3(
		.clk(route_units__clk[3]),
		.reset(route_units__reset[3]),
		.recv__msg(route_units__recv__msg[3]),
		.recv__rdy(route_units__recv__rdy[3]),
		.recv__val(route_units__recv__val[3]),
		.send__msg(route_units__send__msg[3]),
		.send__rdy(route_units__send__rdy[3]),
		.send__val(route_units__send__val[3])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__4(
		.clk(route_units__clk[4]),
		.reset(route_units__reset[4]),
		.recv__msg(route_units__recv__msg[4]),
		.recv__rdy(route_units__recv__rdy[4]),
		.recv__val(route_units__recv__val[4]),
		.send__msg(route_units__send__msg[4]),
		.send__rdy(route_units__send__rdy[4]),
		.send__val(route_units__send__val[4])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__5(
		.clk(route_units__clk[5]),
		.reset(route_units__reset[5]),
		.recv__msg(route_units__recv__msg[5]),
		.recv__rdy(route_units__recv__rdy[5]),
		.recv__val(route_units__recv__val[5]),
		.send__msg(route_units__send__msg[5]),
		.send__rdy(route_units__send__rdy[5]),
		.send__val(route_units__send__val[5])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__6(
		.clk(route_units__clk[6]),
		.reset(route_units__reset[6]),
		.recv__msg(route_units__recv__msg[6]),
		.recv__rdy(route_units__recv__rdy[6]),
		.recv__val(route_units__recv__val[6]),
		.send__msg(route_units__send__msg[6]),
		.send__rdy(route_units__send__rdy[6]),
		.send__val(route_units__send__val[6])
	);
	XbarRouteUnitRTL__c10e2f70a9924864 route_units__7(
		.clk(route_units__clk[7]),
		.reset(route_units__reset[7]),
		.recv__msg(route_units__recv__msg[7]),
		.recv__rdy(route_units__recv__rdy[7]),
		.recv__val(route_units__recv__val[7]),
		.send__msg(route_units__send__msg[7]),
		.send__rdy(route_units__send__rdy[7]),
		.send__val(route_units__send__val[7])
	);
	wire [0:0] switch_units__clk [0:2];
	wire [0:0] switch_units__reset [0:2];
	wire [327:0] switch_units__recv__msg [0:2];
	wire [7:0] switch_units__recv__rdy [0:2];
	wire [7:0] switch_units__recv__val [0:2];
	wire [40:0] switch_units__send__msg [0:2];
	wire [0:0] switch_units__send__rdy [0:2];
	wire [0:0] switch_units__send__val [0:2];
	SwitchUnitRTL__9c1eaf0258045ad0 switch_units__0(
		.clk(switch_units__clk[0]),
		.reset(switch_units__reset[0]),
		.recv__msg(switch_units__recv__msg[0]),
		.recv__rdy(switch_units__recv__rdy[0]),
		.recv__val(switch_units__recv__val[0]),
		.send__msg(switch_units__send__msg[0]),
		.send__rdy(switch_units__send__rdy[0]),
		.send__val(switch_units__send__val[0])
	);
	SwitchUnitRTL__9c1eaf0258045ad0 switch_units__1(
		.clk(switch_units__clk[1]),
		.reset(switch_units__reset[1]),
		.recv__msg(switch_units__recv__msg[1]),
		.recv__rdy(switch_units__recv__rdy[1]),
		.recv__val(switch_units__recv__val[1]),
		.send__msg(switch_units__send__msg[1]),
		.send__rdy(switch_units__send__rdy[1]),
		.send__val(switch_units__send__val[1])
	);
	SwitchUnitRTL__9c1eaf0258045ad0 switch_units__2(
		.clk(switch_units__clk[2]),
		.reset(switch_units__reset[2]),
		.recv__msg(switch_units__recv__msg[2]),
		.recv__rdy(switch_units__recv__rdy[2]),
		.recv__val(switch_units__recv__val[2]),
		.send__msg(switch_units__send__msg[2]),
		.send__rdy(switch_units__send__rdy[2]),
		.send__val(switch_units__send__val[2])
	);
	assign input_units__clk[0] = clk;
	assign input_units__reset[0] = reset;
	assign input_units__clk[1] = clk;
	assign input_units__reset[1] = reset;
	assign input_units__clk[2] = clk;
	assign input_units__reset[2] = reset;
	assign input_units__clk[3] = clk;
	assign input_units__reset[3] = reset;
	assign input_units__clk[4] = clk;
	assign input_units__reset[4] = reset;
	assign input_units__clk[5] = clk;
	assign input_units__reset[5] = reset;
	assign input_units__clk[6] = clk;
	assign input_units__reset[6] = reset;
	assign input_units__clk[7] = clk;
	assign input_units__reset[7] = reset;
	assign route_units__clk[0] = clk;
	assign route_units__reset[0] = reset;
	assign route_units__clk[1] = clk;
	assign route_units__reset[1] = reset;
	assign route_units__clk[2] = clk;
	assign route_units__reset[2] = reset;
	assign route_units__clk[3] = clk;
	assign route_units__reset[3] = reset;
	assign route_units__clk[4] = clk;
	assign route_units__reset[4] = reset;
	assign route_units__clk[5] = clk;
	assign route_units__reset[5] = reset;
	assign route_units__clk[6] = clk;
	assign route_units__reset[6] = reset;
	assign route_units__clk[7] = clk;
	assign route_units__reset[7] = reset;
	assign switch_units__clk[0] = clk;
	assign switch_units__reset[0] = reset;
	assign switch_units__clk[1] = clk;
	assign switch_units__reset[1] = reset;
	assign switch_units__clk[2] = clk;
	assign switch_units__reset[2] = reset;
	assign output_units__clk[0] = clk;
	assign output_units__reset[0] = reset;
	assign output_units__clk[1] = clk;
	assign output_units__reset[1] = reset;
	assign output_units__clk[2] = clk;
	assign output_units__reset[2] = reset;
	assign input_units__recv__msg[0] = recv__msg[287+:41];
	assign recv__rdy[7+:1] = input_units__recv__rdy[0];
	assign input_units__recv__val[0] = recv__val[7+:1];
	assign route_units__recv__msg[0] = input_units__send__msg[0];
	assign input_units__send__rdy[0] = route_units__recv__rdy[0];
	assign route_units__recv__val[0] = input_units__send__val[0];
	assign input_units__recv__msg[1] = recv__msg[246+:41];
	assign recv__rdy[6+:1] = input_units__recv__rdy[1];
	assign input_units__recv__val[1] = recv__val[6+:1];
	assign route_units__recv__msg[1] = input_units__send__msg[1];
	assign input_units__send__rdy[1] = route_units__recv__rdy[1];
	assign route_units__recv__val[1] = input_units__send__val[1];
	assign input_units__recv__msg[2] = recv__msg[205+:41];
	assign recv__rdy[5+:1] = input_units__recv__rdy[2];
	assign input_units__recv__val[2] = recv__val[5+:1];
	assign route_units__recv__msg[2] = input_units__send__msg[2];
	assign input_units__send__rdy[2] = route_units__recv__rdy[2];
	assign route_units__recv__val[2] = input_units__send__val[2];
	assign input_units__recv__msg[3] = recv__msg[164+:41];
	assign recv__rdy[4+:1] = input_units__recv__rdy[3];
	assign input_units__recv__val[3] = recv__val[4+:1];
	assign route_units__recv__msg[3] = input_units__send__msg[3];
	assign input_units__send__rdy[3] = route_units__recv__rdy[3];
	assign route_units__recv__val[3] = input_units__send__val[3];
	assign input_units__recv__msg[4] = recv__msg[123+:41];
	assign recv__rdy[3+:1] = input_units__recv__rdy[4];
	assign input_units__recv__val[4] = recv__val[3+:1];
	assign route_units__recv__msg[4] = input_units__send__msg[4];
	assign input_units__send__rdy[4] = route_units__recv__rdy[4];
	assign route_units__recv__val[4] = input_units__send__val[4];
	assign input_units__recv__msg[5] = recv__msg[82+:41];
	assign recv__rdy[2+:1] = input_units__recv__rdy[5];
	assign input_units__recv__val[5] = recv__val[2+:1];
	assign route_units__recv__msg[5] = input_units__send__msg[5];
	assign input_units__send__rdy[5] = route_units__recv__rdy[5];
	assign route_units__recv__val[5] = input_units__send__val[5];
	assign input_units__recv__msg[6] = recv__msg[41+:41];
	assign recv__rdy[1+:1] = input_units__recv__rdy[6];
	assign input_units__recv__val[6] = recv__val[1+:1];
	assign route_units__recv__msg[6] = input_units__send__msg[6];
	assign input_units__send__rdy[6] = route_units__recv__rdy[6];
	assign route_units__recv__val[6] = input_units__send__val[6];
	assign input_units__recv__msg[7] = recv__msg[0+:41];
	assign recv__rdy[0+:1] = input_units__recv__rdy[7];
	assign input_units__recv__val[7] = recv__val[0+:1];
	assign route_units__recv__msg[7] = input_units__send__msg[7];
	assign input_units__send__rdy[7] = route_units__recv__rdy[7];
	assign route_units__recv__val[7] = input_units__send__val[7];
	assign switch_units__recv__msg[0][287+:41] = route_units__send__msg[0][82+:41];
	assign route_units__send__rdy[0][2+:1] = switch_units__recv__rdy[0][7+:1];
	assign switch_units__recv__val[0][7+:1] = route_units__send__val[0][2+:1];
	assign switch_units__recv__msg[1][287+:41] = route_units__send__msg[0][41+:41];
	assign route_units__send__rdy[0][1+:1] = switch_units__recv__rdy[1][7+:1];
	assign switch_units__recv__val[1][7+:1] = route_units__send__val[0][1+:1];
	assign switch_units__recv__msg[2][287+:41] = route_units__send__msg[0][0+:41];
	assign route_units__send__rdy[0][0+:1] = switch_units__recv__rdy[2][7+:1];
	assign switch_units__recv__val[2][7+:1] = route_units__send__val[0][0+:1];
	assign switch_units__recv__msg[0][246+:41] = route_units__send__msg[1][82+:41];
	assign route_units__send__rdy[1][2+:1] = switch_units__recv__rdy[0][6+:1];
	assign switch_units__recv__val[0][6+:1] = route_units__send__val[1][2+:1];
	assign switch_units__recv__msg[1][246+:41] = route_units__send__msg[1][41+:41];
	assign route_units__send__rdy[1][1+:1] = switch_units__recv__rdy[1][6+:1];
	assign switch_units__recv__val[1][6+:1] = route_units__send__val[1][1+:1];
	assign switch_units__recv__msg[2][246+:41] = route_units__send__msg[1][0+:41];
	assign route_units__send__rdy[1][0+:1] = switch_units__recv__rdy[2][6+:1];
	assign switch_units__recv__val[2][6+:1] = route_units__send__val[1][0+:1];
	assign switch_units__recv__msg[0][205+:41] = route_units__send__msg[2][82+:41];
	assign route_units__send__rdy[2][2+:1] = switch_units__recv__rdy[0][5+:1];
	assign switch_units__recv__val[0][5+:1] = route_units__send__val[2][2+:1];
	assign switch_units__recv__msg[1][205+:41] = route_units__send__msg[2][41+:41];
	assign route_units__send__rdy[2][1+:1] = switch_units__recv__rdy[1][5+:1];
	assign switch_units__recv__val[1][5+:1] = route_units__send__val[2][1+:1];
	assign switch_units__recv__msg[2][205+:41] = route_units__send__msg[2][0+:41];
	assign route_units__send__rdy[2][0+:1] = switch_units__recv__rdy[2][5+:1];
	assign switch_units__recv__val[2][5+:1] = route_units__send__val[2][0+:1];
	assign switch_units__recv__msg[0][164+:41] = route_units__send__msg[3][82+:41];
	assign route_units__send__rdy[3][2+:1] = switch_units__recv__rdy[0][4+:1];
	assign switch_units__recv__val[0][4+:1] = route_units__send__val[3][2+:1];
	assign switch_units__recv__msg[1][164+:41] = route_units__send__msg[3][41+:41];
	assign route_units__send__rdy[3][1+:1] = switch_units__recv__rdy[1][4+:1];
	assign switch_units__recv__val[1][4+:1] = route_units__send__val[3][1+:1];
	assign switch_units__recv__msg[2][164+:41] = route_units__send__msg[3][0+:41];
	assign route_units__send__rdy[3][0+:1] = switch_units__recv__rdy[2][4+:1];
	assign switch_units__recv__val[2][4+:1] = route_units__send__val[3][0+:1];
	assign switch_units__recv__msg[0][123+:41] = route_units__send__msg[4][82+:41];
	assign route_units__send__rdy[4][2+:1] = switch_units__recv__rdy[0][3+:1];
	assign switch_units__recv__val[0][3+:1] = route_units__send__val[4][2+:1];
	assign switch_units__recv__msg[1][123+:41] = route_units__send__msg[4][41+:41];
	assign route_units__send__rdy[4][1+:1] = switch_units__recv__rdy[1][3+:1];
	assign switch_units__recv__val[1][3+:1] = route_units__send__val[4][1+:1];
	assign switch_units__recv__msg[2][123+:41] = route_units__send__msg[4][0+:41];
	assign route_units__send__rdy[4][0+:1] = switch_units__recv__rdy[2][3+:1];
	assign switch_units__recv__val[2][3+:1] = route_units__send__val[4][0+:1];
	assign switch_units__recv__msg[0][82+:41] = route_units__send__msg[5][82+:41];
	assign route_units__send__rdy[5][2+:1] = switch_units__recv__rdy[0][2+:1];
	assign switch_units__recv__val[0][2+:1] = route_units__send__val[5][2+:1];
	assign switch_units__recv__msg[1][82+:41] = route_units__send__msg[5][41+:41];
	assign route_units__send__rdy[5][1+:1] = switch_units__recv__rdy[1][2+:1];
	assign switch_units__recv__val[1][2+:1] = route_units__send__val[5][1+:1];
	assign switch_units__recv__msg[2][82+:41] = route_units__send__msg[5][0+:41];
	assign route_units__send__rdy[5][0+:1] = switch_units__recv__rdy[2][2+:1];
	assign switch_units__recv__val[2][2+:1] = route_units__send__val[5][0+:1];
	assign switch_units__recv__msg[0][41+:41] = route_units__send__msg[6][82+:41];
	assign route_units__send__rdy[6][2+:1] = switch_units__recv__rdy[0][1+:1];
	assign switch_units__recv__val[0][1+:1] = route_units__send__val[6][2+:1];
	assign switch_units__recv__msg[1][41+:41] = route_units__send__msg[6][41+:41];
	assign route_units__send__rdy[6][1+:1] = switch_units__recv__rdy[1][1+:1];
	assign switch_units__recv__val[1][1+:1] = route_units__send__val[6][1+:1];
	assign switch_units__recv__msg[2][41+:41] = route_units__send__msg[6][0+:41];
	assign route_units__send__rdy[6][0+:1] = switch_units__recv__rdy[2][1+:1];
	assign switch_units__recv__val[2][1+:1] = route_units__send__val[6][0+:1];
	assign switch_units__recv__msg[0][0+:41] = route_units__send__msg[7][82+:41];
	assign route_units__send__rdy[7][2+:1] = switch_units__recv__rdy[0][0+:1];
	assign switch_units__recv__val[0][0+:1] = route_units__send__val[7][2+:1];
	assign switch_units__recv__msg[1][0+:41] = route_units__send__msg[7][41+:41];
	assign route_units__send__rdy[7][1+:1] = switch_units__recv__rdy[1][0+:1];
	assign switch_units__recv__val[1][0+:1] = route_units__send__val[7][1+:1];
	assign switch_units__recv__msg[2][0+:41] = route_units__send__msg[7][0+:41];
	assign route_units__send__rdy[7][0+:1] = switch_units__recv__rdy[2][0+:1];
	assign switch_units__recv__val[2][0+:1] = route_units__send__val[7][0+:1];
	assign output_units__recv__msg[0] = switch_units__send__msg[0];
	assign switch_units__send__rdy[0] = output_units__recv__rdy[0];
	assign output_units__recv__val[0] = switch_units__send__val[0];
	assign send__msg[82+:41] = output_units__send__msg[0];
	assign output_units__send__rdy[0] = send__rdy[2+:1];
	assign send__val[2+:1] = output_units__send__val[0];
	assign output_units__recv__msg[1] = switch_units__send__msg[1];
	assign switch_units__send__rdy[1] = output_units__recv__rdy[1];
	assign output_units__recv__val[1] = switch_units__send__val[1];
	assign send__msg[41+:41] = output_units__send__msg[1];
	assign output_units__send__rdy[1] = send__rdy[1+:1];
	assign send__val[1+:1] = output_units__send__val[1];
	assign output_units__recv__msg[2] = switch_units__send__msg[2];
	assign switch_units__send__rdy[2] = output_units__recv__rdy[2];
	assign output_units__recv__val[2] = switch_units__send__val[2];
	assign send__msg[0+:41] = output_units__send__msg[2];
	assign output_units__send__rdy[2] = send__rdy[0+:1];
	assign send__val[0+:1] = output_units__send__val[2];
endmodule
module Mux__Type_MemAccessPacket_3_8_256__f4c6f94bd69b1bb9__ninputs_2 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [81:0] in_;
	output reg [40:0] out;
	input wire [0:0] reset;
	input wire [0:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(1 - sel) * 41+:41];
	end
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__e9a24ecc0d72b8d1 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [40:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [40:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [40:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 41+:41] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 41+:41];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module BypassQueueDpathRTL__b5fa23b42355ade8 (
	clk,
	mux_sel,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] mux_sel;
	input wire [0:0] raddr;
	input wire [40:0] recv_msg;
	input wire [0:0] reset;
	output wire [40:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] mux__clk;
	wire [81:0] mux__in_;
	wire [40:0] mux__out;
	wire [0:0] mux__reset;
	wire [0:0] mux__sel;
	Mux__Type_MemAccessPacket_3_8_256__f4c6f94bd69b1bb9__ninputs_2 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [40:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [40:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__e9a24ecc0d72b8d1 rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:41] = recv_msg;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign mux__sel = mux_sel;
	assign mux__in_[41+:41] = rf__rdata[0+:41];
	assign mux__in_[0+:41] = recv_msg;
	assign send_msg = mux__out;
endmodule
module BypassQueueRTL__b5fa23b42355ade8 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__mux_sel;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	BypassQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.mux_sel(ctrl__mux_sel),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__mux_sel;
	wire [0:0] dpath__raddr;
	wire [40:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [40:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	BypassQueueDpathRTL__b5fa23b42355ade8 dpath(
		.clk(dpath__clk),
		.mux_sel(dpath__mux_sel),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign dpath__mux_sel = ctrl__mux_sel;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign count = ctrl__count;
	assign dpath__recv_msg = recv__msg;
	assign send__msg = dpath__send_msg;
endmodule
module InputUnitRTL__489c9a01fc68441a (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queue__clk;
	wire [1:0] queue__count;
	wire [0:0] queue__reset;
	wire [40:0] queue__recv__msg;
	wire [0:0] queue__recv__rdy;
	wire [0:0] queue__recv__val;
	wire [40:0] queue__send__msg;
	wire [0:0] queue__send__rdy;
	wire [0:0] queue__send__val;
	BypassQueueRTL__b5fa23b42355ade8 queue(
		.clk(queue__clk),
		.count(queue__count),
		.reset(queue__reset),
		.recv__msg(queue__recv__msg),
		.recv__rdy(queue__recv__rdy),
		.recv__val(queue__recv__val),
		.send__msg(queue__send__msg),
		.send__rdy(queue__send__rdy),
		.send__val(queue__send__val)
	);
	assign queue__clk = clk;
	assign queue__reset = reset;
	assign queue__recv__msg = recv__msg;
	assign recv__rdy = queue__recv__rdy;
	assign queue__recv__val = recv__val;
	assign send__msg = queue__send__msg;
	assign queue__send__rdy = send__rdy;
	assign send__val = queue__send__val;
endmodule
module OutputUnitRTL__b2f6721ccf1720c1 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	assign send__msg = recv__msg;
	assign recv__rdy = send__rdy;
	assign send__val = recv__val;
endmodule
module XbarRouteUnitRTL__be6edda3c80e60ce (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [40:0] recv__msg;
	output reg [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [327:0] send__msg;
	input wire [7:0] send__rdy;
	output reg [7:0] send__val;
	localparam [3:0] __const__num_outports_at_up_ru_routing = 4'd8;
	reg [2:0] out_dir;
	wire [7:0] send_val;
	always @(*) begin : up_ru_recv_rdy
		if (_sv2v_0)
			;
		recv__rdy = send__rdy[7 - out_dir+:1] > 1'd0;
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : up_ru_routing
		if (_sv2v_0)
			;
		out_dir = recv__msg[38-:3];
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_up_ru_routing; i = i + 1'd1)
				send__val[7 - sv2v_cast_3(i)+:1] = 1'd0;
		end
		if (recv__val)
			send__val[7 - out_dir+:1] = 1'd1;
	end
	assign send__msg[287+:41] = recv__msg;
	assign send_val[0:0] = send__val[7+:1];
	assign send__msg[246+:41] = recv__msg;
	assign send_val[1:1] = send__val[6+:1];
	assign send__msg[205+:41] = recv__msg;
	assign send_val[2:2] = send__val[5+:1];
	assign send__msg[164+:41] = recv__msg;
	assign send_val[3:3] = send__val[4+:1];
	assign send__msg[123+:41] = recv__msg;
	assign send_val[4:4] = send__val[3+:1];
	assign send__msg[82+:41] = recv__msg;
	assign send_val[5:5] = send__val[2+:1];
	assign send__msg[41+:41] = recv__msg;
	assign send_val[6:6] = send__val[1+:1];
	assign send__msg[0+:41] = recv__msg;
	assign send_val[7:7] = send__val[0+:1];
	initial _sv2v_0 = 0;
endmodule
module RegEnRst__Type_Bits3__reset_value_1 (
	clk,
	en,
	in_,
	out,
	reset
);
	input wire [0:0] clk;
	input wire [0:0] en;
	input wire [2:0] in_;
	output reg [2:0] out;
	input wire [0:0] reset;
	localparam [0:0] __const__reset_value_at_up_regenrst = 1'd1;
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(posedge clk) begin : up_regenrst
		if (reset)
			out <= sv2v_cast_3(__const__reset_value_at_up_regenrst);
		else if (en)
			out <= in_;
	end
endmodule
module RoundRobinArbiterEn__nreqs_3 (
	clk,
	en,
	grants,
	reqs,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] en;
	output reg [2:0] grants;
	input wire [2:0] reqs;
	input wire [0:0] reset;
	localparam [1:0] __const__nreqs_at_comb_reqs_int = 2'd3;
	localparam [2:0] __const__nreqsX2_at_comb_reqs_int = 3'd6;
	localparam [1:0] __const__nreqs_at_comb_grants = 2'd3;
	localparam [1:0] __const__nreqs_at_comb_priority_int = 2'd3;
	localparam [2:0] __const__nreqsX2_at_comb_priority_int = 3'd6;
	localparam [2:0] __const__nreqsX2_at_comb_kills = 3'd6;
	localparam [2:0] __const__nreqsX2_at_comb_grants_int = 3'd6;
	reg [5:0] grants_int;
	reg [6:0] kills;
	reg [0:0] priority_en;
	reg [5:0] priority_int;
	reg [5:0] reqs_int;
	wire [0:0] priority_reg__clk;
	wire [0:0] priority_reg__en;
	wire [2:0] priority_reg__in_;
	wire [2:0] priority_reg__out;
	wire [0:0] priority_reg__reset;
	RegEnRst__Type_Bits3__reset_value_1 priority_reg(
		.clk(priority_reg__clk),
		.en(priority_reg__en),
		.in_(priority_reg__in_),
		.out(priority_reg__out),
		.reset(priority_reg__reset)
	);
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : comb_grants
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqs_at_comb_grants; i = i + 1'd1)
				grants[sv2v_cast_2(i)] = grants_int[sv2v_cast_3(i)] | grants_int[sv2v_cast_3(__const__nreqs_at_comb_grants) + sv2v_cast_3(i)];
		end
	end
	always @(*) begin : comb_grants_int
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_grants_int; i = i + 1'd1)
				if (priority_int[sv2v_cast_3(i)])
					grants_int[sv2v_cast_3(i)] = reqs_int[sv2v_cast_3(i)];
				else
					grants_int[sv2v_cast_3(i)] = ~kills[sv2v_cast_3(i)] & reqs_int[sv2v_cast_3(i)];
		end
	end
	always @(*) begin : comb_kills
		if (_sv2v_0)
			;
		kills[3'd0] = 1'd1;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__nreqsX2_at_comb_kills; i = i + 1'd1)
				if (priority_int[sv2v_cast_3(i)])
					kills[sv2v_cast_3(i) + 3'd1] = reqs_int[sv2v_cast_3(i)];
				else
					kills[sv2v_cast_3(i) + 3'd1] = kills[sv2v_cast_3(i)] | (~kills[sv2v_cast_3(i)] & reqs_int[sv2v_cast_3(i)]);
		end
	end
	always @(*) begin : comb_priority_en
		if (_sv2v_0)
			;
		priority_en = (grants != 3'd0) & en;
	end
	always @(*) begin : comb_priority_int
		if (_sv2v_0)
			;
		priority_int[3'd2:3'd0] = priority_reg__out;
		priority_int[3'd5:sv2v_cast_3(__const__nreqs_at_comb_priority_int)] = 3'd0;
	end
	always @(*) begin : comb_reqs_int
		if (_sv2v_0)
			;
		reqs_int[3'd2:3'd0] = reqs;
		reqs_int[3'd5:sv2v_cast_3(__const__nreqs_at_comb_reqs_int)] = reqs;
	end
	assign priority_reg__clk = clk;
	assign priority_reg__reset = reset;
	assign priority_reg__en = priority_en;
	assign priority_reg__in_[2:1] = grants[1:0];
	assign priority_reg__in_[0:0] = grants[2:2];
	initial _sv2v_0 = 0;
endmodule
module Encoder__in_nbits_3__out_nbits_2 (
	clk,
	in_,
	out,
	reset
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [2:0] in_;
	output reg [1:0] out;
	input wire [0:0] reset;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : encode
		if (_sv2v_0)
			;
		out = 2'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < 2'd3; i = i + 1'd1)
				if (in_[sv2v_cast_2(i)])
					out = sv2v_cast_2(i);
		end
	end
	initial _sv2v_0 = 0;
endmodule
module Mux__Type_MemAccessPacket_3_8_256__f4c6f94bd69b1bb9__ninputs_3 (
	clk,
	in_,
	out,
	reset,
	sel
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [122:0] in_;
	output reg [40:0] out;
	input wire [0:0] reset;
	input wire [1:0] sel;
	always @(*) begin : up_mux
		if (_sv2v_0)
			;
		out = in_[(2 - sel) * 41+:41];
	end
	initial _sv2v_0 = 0;
endmodule
module SwitchUnitRTL__8e58b58c5b3c195f (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [122:0] recv__msg;
	output reg [2:0] recv__rdy;
	input wire [2:0] recv__val;
	output wire [40:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	localparam [1:0] __const__num_inports_at_up_get_en = 2'd3;
	wire [0:0] arbiter__clk;
	wire [0:0] arbiter__en;
	wire [2:0] arbiter__grants;
	wire [2:0] arbiter__reqs;
	wire [0:0] arbiter__reset;
	RoundRobinArbiterEn__nreqs_3 arbiter(
		.clk(arbiter__clk),
		.en(arbiter__en),
		.grants(arbiter__grants),
		.reqs(arbiter__reqs),
		.reset(arbiter__reset)
	);
	wire [0:0] encoder__clk;
	wire [2:0] encoder__in_;
	wire [1:0] encoder__out;
	wire [0:0] encoder__reset;
	Encoder__in_nbits_3__out_nbits_2 encoder(
		.clk(encoder__clk),
		.in_(encoder__in_),
		.out(encoder__out),
		.reset(encoder__reset)
	);
	wire [0:0] mux__clk;
	wire [122:0] mux__in_;
	wire [40:0] mux__out;
	wire [0:0] mux__reset;
	wire [1:0] mux__sel;
	Mux__Type_MemAccessPacket_3_8_256__f4c6f94bd69b1bb9__ninputs_3 mux(
		.clk(mux__clk),
		.in_(mux__in_),
		.out(mux__out),
		.reset(mux__reset),
		.sel(mux__sel)
	);
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : up_get_en
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_up_get_en; i = i + 1'd1)
				recv__rdy[2 - sv2v_cast_2(i)+:1] = send__rdy & (mux__sel == sv2v_cast_2(i));
		end
	end
	always @(*) begin : up_send_val
		if (_sv2v_0)
			;
		send__val = arbiter__grants > 3'd0;
	end
	assign arbiter__clk = clk;
	assign arbiter__reset = reset;
	assign arbiter__en = 1'd1;
	assign mux__clk = clk;
	assign mux__reset = reset;
	assign send__msg = mux__out;
	assign encoder__clk = clk;
	assign encoder__reset = reset;
	assign encoder__in_ = arbiter__grants;
	assign mux__sel = encoder__out;
	assign arbiter__reqs[0:0] = recv__val[2+:1];
	assign mux__in_[82+:41] = recv__msg[82+:41];
	assign arbiter__reqs[1:1] = recv__val[1+:1];
	assign mux__in_[41+:41] = recv__msg[41+:41];
	assign arbiter__reqs[2:2] = recv__val[0+:1];
	assign mux__in_[0+:41] = recv__msg[0+:41];
	initial _sv2v_0 = 0;
endmodule
module XbarBypassQueueRTL__7ec2e6ffbe66ee50 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [122:0] recv__msg;
	output wire [2:0] recv__rdy;
	input wire [2:0] recv__val;
	output wire [327:0] send__msg;
	input wire [7:0] send__rdy;
	output wire [7:0] send__val;
	wire [0:0] input_units__clk [0:2];
	wire [0:0] input_units__reset [0:2];
	wire [40:0] input_units__recv__msg [0:2];
	wire [0:0] input_units__recv__rdy [0:2];
	wire [0:0] input_units__recv__val [0:2];
	wire [40:0] input_units__send__msg [0:2];
	wire [0:0] input_units__send__rdy [0:2];
	wire [0:0] input_units__send__val [0:2];
	InputUnitRTL__489c9a01fc68441a input_units__0(
		.clk(input_units__clk[0]),
		.reset(input_units__reset[0]),
		.recv__msg(input_units__recv__msg[0]),
		.recv__rdy(input_units__recv__rdy[0]),
		.recv__val(input_units__recv__val[0]),
		.send__msg(input_units__send__msg[0]),
		.send__rdy(input_units__send__rdy[0]),
		.send__val(input_units__send__val[0])
	);
	InputUnitRTL__489c9a01fc68441a input_units__1(
		.clk(input_units__clk[1]),
		.reset(input_units__reset[1]),
		.recv__msg(input_units__recv__msg[1]),
		.recv__rdy(input_units__recv__rdy[1]),
		.recv__val(input_units__recv__val[1]),
		.send__msg(input_units__send__msg[1]),
		.send__rdy(input_units__send__rdy[1]),
		.send__val(input_units__send__val[1])
	);
	InputUnitRTL__489c9a01fc68441a input_units__2(
		.clk(input_units__clk[2]),
		.reset(input_units__reset[2]),
		.recv__msg(input_units__recv__msg[2]),
		.recv__rdy(input_units__recv__rdy[2]),
		.recv__val(input_units__recv__val[2]),
		.send__msg(input_units__send__msg[2]),
		.send__rdy(input_units__send__rdy[2]),
		.send__val(input_units__send__val[2])
	);
	wire [0:0] output_units__clk [0:7];
	wire [0:0] output_units__reset [0:7];
	wire [40:0] output_units__recv__msg [0:7];
	wire [0:0] output_units__recv__rdy [0:7];
	wire [0:0] output_units__recv__val [0:7];
	wire [40:0] output_units__send__msg [0:7];
	wire [0:0] output_units__send__rdy [0:7];
	wire [0:0] output_units__send__val [0:7];
	OutputUnitRTL__b2f6721ccf1720c1 output_units__0(
		.clk(output_units__clk[0]),
		.reset(output_units__reset[0]),
		.recv__msg(output_units__recv__msg[0]),
		.recv__rdy(output_units__recv__rdy[0]),
		.recv__val(output_units__recv__val[0]),
		.send__msg(output_units__send__msg[0]),
		.send__rdy(output_units__send__rdy[0]),
		.send__val(output_units__send__val[0])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__1(
		.clk(output_units__clk[1]),
		.reset(output_units__reset[1]),
		.recv__msg(output_units__recv__msg[1]),
		.recv__rdy(output_units__recv__rdy[1]),
		.recv__val(output_units__recv__val[1]),
		.send__msg(output_units__send__msg[1]),
		.send__rdy(output_units__send__rdy[1]),
		.send__val(output_units__send__val[1])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__2(
		.clk(output_units__clk[2]),
		.reset(output_units__reset[2]),
		.recv__msg(output_units__recv__msg[2]),
		.recv__rdy(output_units__recv__rdy[2]),
		.recv__val(output_units__recv__val[2]),
		.send__msg(output_units__send__msg[2]),
		.send__rdy(output_units__send__rdy[2]),
		.send__val(output_units__send__val[2])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__3(
		.clk(output_units__clk[3]),
		.reset(output_units__reset[3]),
		.recv__msg(output_units__recv__msg[3]),
		.recv__rdy(output_units__recv__rdy[3]),
		.recv__val(output_units__recv__val[3]),
		.send__msg(output_units__send__msg[3]),
		.send__rdy(output_units__send__rdy[3]),
		.send__val(output_units__send__val[3])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__4(
		.clk(output_units__clk[4]),
		.reset(output_units__reset[4]),
		.recv__msg(output_units__recv__msg[4]),
		.recv__rdy(output_units__recv__rdy[4]),
		.recv__val(output_units__recv__val[4]),
		.send__msg(output_units__send__msg[4]),
		.send__rdy(output_units__send__rdy[4]),
		.send__val(output_units__send__val[4])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__5(
		.clk(output_units__clk[5]),
		.reset(output_units__reset[5]),
		.recv__msg(output_units__recv__msg[5]),
		.recv__rdy(output_units__recv__rdy[5]),
		.recv__val(output_units__recv__val[5]),
		.send__msg(output_units__send__msg[5]),
		.send__rdy(output_units__send__rdy[5]),
		.send__val(output_units__send__val[5])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__6(
		.clk(output_units__clk[6]),
		.reset(output_units__reset[6]),
		.recv__msg(output_units__recv__msg[6]),
		.recv__rdy(output_units__recv__rdy[6]),
		.recv__val(output_units__recv__val[6]),
		.send__msg(output_units__send__msg[6]),
		.send__rdy(output_units__send__rdy[6]),
		.send__val(output_units__send__val[6])
	);
	OutputUnitRTL__b2f6721ccf1720c1 output_units__7(
		.clk(output_units__clk[7]),
		.reset(output_units__reset[7]),
		.recv__msg(output_units__recv__msg[7]),
		.recv__rdy(output_units__recv__rdy[7]),
		.recv__val(output_units__recv__val[7]),
		.send__msg(output_units__send__msg[7]),
		.send__rdy(output_units__send__rdy[7]),
		.send__val(output_units__send__val[7])
	);
	wire [0:0] route_units__clk [0:2];
	wire [0:0] route_units__reset [0:2];
	wire [40:0] route_units__recv__msg [0:2];
	wire [0:0] route_units__recv__rdy [0:2];
	wire [0:0] route_units__recv__val [0:2];
	wire [327:0] route_units__send__msg [0:2];
	wire [7:0] route_units__send__rdy [0:2];
	wire [7:0] route_units__send__val [0:2];
	XbarRouteUnitRTL__be6edda3c80e60ce route_units__0(
		.clk(route_units__clk[0]),
		.reset(route_units__reset[0]),
		.recv__msg(route_units__recv__msg[0]),
		.recv__rdy(route_units__recv__rdy[0]),
		.recv__val(route_units__recv__val[0]),
		.send__msg(route_units__send__msg[0]),
		.send__rdy(route_units__send__rdy[0]),
		.send__val(route_units__send__val[0])
	);
	XbarRouteUnitRTL__be6edda3c80e60ce route_units__1(
		.clk(route_units__clk[1]),
		.reset(route_units__reset[1]),
		.recv__msg(route_units__recv__msg[1]),
		.recv__rdy(route_units__recv__rdy[1]),
		.recv__val(route_units__recv__val[1]),
		.send__msg(route_units__send__msg[1]),
		.send__rdy(route_units__send__rdy[1]),
		.send__val(route_units__send__val[1])
	);
	XbarRouteUnitRTL__be6edda3c80e60ce route_units__2(
		.clk(route_units__clk[2]),
		.reset(route_units__reset[2]),
		.recv__msg(route_units__recv__msg[2]),
		.recv__rdy(route_units__recv__rdy[2]),
		.recv__val(route_units__recv__val[2]),
		.send__msg(route_units__send__msg[2]),
		.send__rdy(route_units__send__rdy[2]),
		.send__val(route_units__send__val[2])
	);
	wire [0:0] switch_units__clk [0:7];
	wire [0:0] switch_units__reset [0:7];
	wire [122:0] switch_units__recv__msg [0:7];
	wire [2:0] switch_units__recv__rdy [0:7];
	wire [2:0] switch_units__recv__val [0:7];
	wire [40:0] switch_units__send__msg [0:7];
	wire [0:0] switch_units__send__rdy [0:7];
	wire [0:0] switch_units__send__val [0:7];
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__0(
		.clk(switch_units__clk[0]),
		.reset(switch_units__reset[0]),
		.recv__msg(switch_units__recv__msg[0]),
		.recv__rdy(switch_units__recv__rdy[0]),
		.recv__val(switch_units__recv__val[0]),
		.send__msg(switch_units__send__msg[0]),
		.send__rdy(switch_units__send__rdy[0]),
		.send__val(switch_units__send__val[0])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__1(
		.clk(switch_units__clk[1]),
		.reset(switch_units__reset[1]),
		.recv__msg(switch_units__recv__msg[1]),
		.recv__rdy(switch_units__recv__rdy[1]),
		.recv__val(switch_units__recv__val[1]),
		.send__msg(switch_units__send__msg[1]),
		.send__rdy(switch_units__send__rdy[1]),
		.send__val(switch_units__send__val[1])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__2(
		.clk(switch_units__clk[2]),
		.reset(switch_units__reset[2]),
		.recv__msg(switch_units__recv__msg[2]),
		.recv__rdy(switch_units__recv__rdy[2]),
		.recv__val(switch_units__recv__val[2]),
		.send__msg(switch_units__send__msg[2]),
		.send__rdy(switch_units__send__rdy[2]),
		.send__val(switch_units__send__val[2])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__3(
		.clk(switch_units__clk[3]),
		.reset(switch_units__reset[3]),
		.recv__msg(switch_units__recv__msg[3]),
		.recv__rdy(switch_units__recv__rdy[3]),
		.recv__val(switch_units__recv__val[3]),
		.send__msg(switch_units__send__msg[3]),
		.send__rdy(switch_units__send__rdy[3]),
		.send__val(switch_units__send__val[3])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__4(
		.clk(switch_units__clk[4]),
		.reset(switch_units__reset[4]),
		.recv__msg(switch_units__recv__msg[4]),
		.recv__rdy(switch_units__recv__rdy[4]),
		.recv__val(switch_units__recv__val[4]),
		.send__msg(switch_units__send__msg[4]),
		.send__rdy(switch_units__send__rdy[4]),
		.send__val(switch_units__send__val[4])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__5(
		.clk(switch_units__clk[5]),
		.reset(switch_units__reset[5]),
		.recv__msg(switch_units__recv__msg[5]),
		.recv__rdy(switch_units__recv__rdy[5]),
		.recv__val(switch_units__recv__val[5]),
		.send__msg(switch_units__send__msg[5]),
		.send__rdy(switch_units__send__rdy[5]),
		.send__val(switch_units__send__val[5])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__6(
		.clk(switch_units__clk[6]),
		.reset(switch_units__reset[6]),
		.recv__msg(switch_units__recv__msg[6]),
		.recv__rdy(switch_units__recv__rdy[6]),
		.recv__val(switch_units__recv__val[6]),
		.send__msg(switch_units__send__msg[6]),
		.send__rdy(switch_units__send__rdy[6]),
		.send__val(switch_units__send__val[6])
	);
	SwitchUnitRTL__8e58b58c5b3c195f switch_units__7(
		.clk(switch_units__clk[7]),
		.reset(switch_units__reset[7]),
		.recv__msg(switch_units__recv__msg[7]),
		.recv__rdy(switch_units__recv__rdy[7]),
		.recv__val(switch_units__recv__val[7]),
		.send__msg(switch_units__send__msg[7]),
		.send__rdy(switch_units__send__rdy[7]),
		.send__val(switch_units__send__val[7])
	);
	assign input_units__clk[0] = clk;
	assign input_units__reset[0] = reset;
	assign input_units__clk[1] = clk;
	assign input_units__reset[1] = reset;
	assign input_units__clk[2] = clk;
	assign input_units__reset[2] = reset;
	assign route_units__clk[0] = clk;
	assign route_units__reset[0] = reset;
	assign route_units__clk[1] = clk;
	assign route_units__reset[1] = reset;
	assign route_units__clk[2] = clk;
	assign route_units__reset[2] = reset;
	assign switch_units__clk[0] = clk;
	assign switch_units__reset[0] = reset;
	assign switch_units__clk[1] = clk;
	assign switch_units__reset[1] = reset;
	assign switch_units__clk[2] = clk;
	assign switch_units__reset[2] = reset;
	assign switch_units__clk[3] = clk;
	assign switch_units__reset[3] = reset;
	assign switch_units__clk[4] = clk;
	assign switch_units__reset[4] = reset;
	assign switch_units__clk[5] = clk;
	assign switch_units__reset[5] = reset;
	assign switch_units__clk[6] = clk;
	assign switch_units__reset[6] = reset;
	assign switch_units__clk[7] = clk;
	assign switch_units__reset[7] = reset;
	assign output_units__clk[0] = clk;
	assign output_units__reset[0] = reset;
	assign output_units__clk[1] = clk;
	assign output_units__reset[1] = reset;
	assign output_units__clk[2] = clk;
	assign output_units__reset[2] = reset;
	assign output_units__clk[3] = clk;
	assign output_units__reset[3] = reset;
	assign output_units__clk[4] = clk;
	assign output_units__reset[4] = reset;
	assign output_units__clk[5] = clk;
	assign output_units__reset[5] = reset;
	assign output_units__clk[6] = clk;
	assign output_units__reset[6] = reset;
	assign output_units__clk[7] = clk;
	assign output_units__reset[7] = reset;
	assign input_units__recv__msg[0] = recv__msg[82+:41];
	assign recv__rdy[2+:1] = input_units__recv__rdy[0];
	assign input_units__recv__val[0] = recv__val[2+:1];
	assign route_units__recv__msg[0] = input_units__send__msg[0];
	assign input_units__send__rdy[0] = route_units__recv__rdy[0];
	assign route_units__recv__val[0] = input_units__send__val[0];
	assign input_units__recv__msg[1] = recv__msg[41+:41];
	assign recv__rdy[1+:1] = input_units__recv__rdy[1];
	assign input_units__recv__val[1] = recv__val[1+:1];
	assign route_units__recv__msg[1] = input_units__send__msg[1];
	assign input_units__send__rdy[1] = route_units__recv__rdy[1];
	assign route_units__recv__val[1] = input_units__send__val[1];
	assign input_units__recv__msg[2] = recv__msg[0+:41];
	assign recv__rdy[0+:1] = input_units__recv__rdy[2];
	assign input_units__recv__val[2] = recv__val[0+:1];
	assign route_units__recv__msg[2] = input_units__send__msg[2];
	assign input_units__send__rdy[2] = route_units__recv__rdy[2];
	assign route_units__recv__val[2] = input_units__send__val[2];
	assign switch_units__recv__msg[0][82+:41] = route_units__send__msg[0][287+:41];
	assign route_units__send__rdy[0][7+:1] = switch_units__recv__rdy[0][2+:1];
	assign switch_units__recv__val[0][2+:1] = route_units__send__val[0][7+:1];
	assign switch_units__recv__msg[1][82+:41] = route_units__send__msg[0][246+:41];
	assign route_units__send__rdy[0][6+:1] = switch_units__recv__rdy[1][2+:1];
	assign switch_units__recv__val[1][2+:1] = route_units__send__val[0][6+:1];
	assign switch_units__recv__msg[2][82+:41] = route_units__send__msg[0][205+:41];
	assign route_units__send__rdy[0][5+:1] = switch_units__recv__rdy[2][2+:1];
	assign switch_units__recv__val[2][2+:1] = route_units__send__val[0][5+:1];
	assign switch_units__recv__msg[3][82+:41] = route_units__send__msg[0][164+:41];
	assign route_units__send__rdy[0][4+:1] = switch_units__recv__rdy[3][2+:1];
	assign switch_units__recv__val[3][2+:1] = route_units__send__val[0][4+:1];
	assign switch_units__recv__msg[4][82+:41] = route_units__send__msg[0][123+:41];
	assign route_units__send__rdy[0][3+:1] = switch_units__recv__rdy[4][2+:1];
	assign switch_units__recv__val[4][2+:1] = route_units__send__val[0][3+:1];
	assign switch_units__recv__msg[5][82+:41] = route_units__send__msg[0][82+:41];
	assign route_units__send__rdy[0][2+:1] = switch_units__recv__rdy[5][2+:1];
	assign switch_units__recv__val[5][2+:1] = route_units__send__val[0][2+:1];
	assign switch_units__recv__msg[6][82+:41] = route_units__send__msg[0][41+:41];
	assign route_units__send__rdy[0][1+:1] = switch_units__recv__rdy[6][2+:1];
	assign switch_units__recv__val[6][2+:1] = route_units__send__val[0][1+:1];
	assign switch_units__recv__msg[7][82+:41] = route_units__send__msg[0][0+:41];
	assign route_units__send__rdy[0][0+:1] = switch_units__recv__rdy[7][2+:1];
	assign switch_units__recv__val[7][2+:1] = route_units__send__val[0][0+:1];
	assign switch_units__recv__msg[0][41+:41] = route_units__send__msg[1][287+:41];
	assign route_units__send__rdy[1][7+:1] = switch_units__recv__rdy[0][1+:1];
	assign switch_units__recv__val[0][1+:1] = route_units__send__val[1][7+:1];
	assign switch_units__recv__msg[1][41+:41] = route_units__send__msg[1][246+:41];
	assign route_units__send__rdy[1][6+:1] = switch_units__recv__rdy[1][1+:1];
	assign switch_units__recv__val[1][1+:1] = route_units__send__val[1][6+:1];
	assign switch_units__recv__msg[2][41+:41] = route_units__send__msg[1][205+:41];
	assign route_units__send__rdy[1][5+:1] = switch_units__recv__rdy[2][1+:1];
	assign switch_units__recv__val[2][1+:1] = route_units__send__val[1][5+:1];
	assign switch_units__recv__msg[3][41+:41] = route_units__send__msg[1][164+:41];
	assign route_units__send__rdy[1][4+:1] = switch_units__recv__rdy[3][1+:1];
	assign switch_units__recv__val[3][1+:1] = route_units__send__val[1][4+:1];
	assign switch_units__recv__msg[4][41+:41] = route_units__send__msg[1][123+:41];
	assign route_units__send__rdy[1][3+:1] = switch_units__recv__rdy[4][1+:1];
	assign switch_units__recv__val[4][1+:1] = route_units__send__val[1][3+:1];
	assign switch_units__recv__msg[5][41+:41] = route_units__send__msg[1][82+:41];
	assign route_units__send__rdy[1][2+:1] = switch_units__recv__rdy[5][1+:1];
	assign switch_units__recv__val[5][1+:1] = route_units__send__val[1][2+:1];
	assign switch_units__recv__msg[6][41+:41] = route_units__send__msg[1][41+:41];
	assign route_units__send__rdy[1][1+:1] = switch_units__recv__rdy[6][1+:1];
	assign switch_units__recv__val[6][1+:1] = route_units__send__val[1][1+:1];
	assign switch_units__recv__msg[7][41+:41] = route_units__send__msg[1][0+:41];
	assign route_units__send__rdy[1][0+:1] = switch_units__recv__rdy[7][1+:1];
	assign switch_units__recv__val[7][1+:1] = route_units__send__val[1][0+:1];
	assign switch_units__recv__msg[0][0+:41] = route_units__send__msg[2][287+:41];
	assign route_units__send__rdy[2][7+:1] = switch_units__recv__rdy[0][0+:1];
	assign switch_units__recv__val[0][0+:1] = route_units__send__val[2][7+:1];
	assign switch_units__recv__msg[1][0+:41] = route_units__send__msg[2][246+:41];
	assign route_units__send__rdy[2][6+:1] = switch_units__recv__rdy[1][0+:1];
	assign switch_units__recv__val[1][0+:1] = route_units__send__val[2][6+:1];
	assign switch_units__recv__msg[2][0+:41] = route_units__send__msg[2][205+:41];
	assign route_units__send__rdy[2][5+:1] = switch_units__recv__rdy[2][0+:1];
	assign switch_units__recv__val[2][0+:1] = route_units__send__val[2][5+:1];
	assign switch_units__recv__msg[3][0+:41] = route_units__send__msg[2][164+:41];
	assign route_units__send__rdy[2][4+:1] = switch_units__recv__rdy[3][0+:1];
	assign switch_units__recv__val[3][0+:1] = route_units__send__val[2][4+:1];
	assign switch_units__recv__msg[4][0+:41] = route_units__send__msg[2][123+:41];
	assign route_units__send__rdy[2][3+:1] = switch_units__recv__rdy[4][0+:1];
	assign switch_units__recv__val[4][0+:1] = route_units__send__val[2][3+:1];
	assign switch_units__recv__msg[5][0+:41] = route_units__send__msg[2][82+:41];
	assign route_units__send__rdy[2][2+:1] = switch_units__recv__rdy[5][0+:1];
	assign switch_units__recv__val[5][0+:1] = route_units__send__val[2][2+:1];
	assign switch_units__recv__msg[6][0+:41] = route_units__send__msg[2][41+:41];
	assign route_units__send__rdy[2][1+:1] = switch_units__recv__rdy[6][0+:1];
	assign switch_units__recv__val[6][0+:1] = route_units__send__val[2][1+:1];
	assign switch_units__recv__msg[7][0+:41] = route_units__send__msg[2][0+:41];
	assign route_units__send__rdy[2][0+:1] = switch_units__recv__rdy[7][0+:1];
	assign switch_units__recv__val[7][0+:1] = route_units__send__val[2][0+:1];
	assign output_units__recv__msg[0] = switch_units__send__msg[0];
	assign switch_units__send__rdy[0] = output_units__recv__rdy[0];
	assign output_units__recv__val[0] = switch_units__send__val[0];
	assign send__msg[287+:41] = output_units__send__msg[0];
	assign output_units__send__rdy[0] = send__rdy[7+:1];
	assign send__val[7+:1] = output_units__send__val[0];
	assign output_units__recv__msg[1] = switch_units__send__msg[1];
	assign switch_units__send__rdy[1] = output_units__recv__rdy[1];
	assign output_units__recv__val[1] = switch_units__send__val[1];
	assign send__msg[246+:41] = output_units__send__msg[1];
	assign output_units__send__rdy[1] = send__rdy[6+:1];
	assign send__val[6+:1] = output_units__send__val[1];
	assign output_units__recv__msg[2] = switch_units__send__msg[2];
	assign switch_units__send__rdy[2] = output_units__recv__rdy[2];
	assign output_units__recv__val[2] = switch_units__send__val[2];
	assign send__msg[205+:41] = output_units__send__msg[2];
	assign output_units__send__rdy[2] = send__rdy[5+:1];
	assign send__val[5+:1] = output_units__send__val[2];
	assign output_units__recv__msg[3] = switch_units__send__msg[3];
	assign switch_units__send__rdy[3] = output_units__recv__rdy[3];
	assign output_units__recv__val[3] = switch_units__send__val[3];
	assign send__msg[164+:41] = output_units__send__msg[3];
	assign output_units__send__rdy[3] = send__rdy[4+:1];
	assign send__val[4+:1] = output_units__send__val[3];
	assign output_units__recv__msg[4] = switch_units__send__msg[4];
	assign switch_units__send__rdy[4] = output_units__recv__rdy[4];
	assign output_units__recv__val[4] = switch_units__send__val[4];
	assign send__msg[123+:41] = output_units__send__msg[4];
	assign output_units__send__rdy[4] = send__rdy[3+:1];
	assign send__val[3+:1] = output_units__send__val[4];
	assign output_units__recv__msg[5] = switch_units__send__msg[5];
	assign switch_units__send__rdy[5] = output_units__recv__rdy[5];
	assign output_units__recv__val[5] = switch_units__send__val[5];
	assign send__msg[82+:41] = output_units__send__msg[5];
	assign output_units__send__rdy[5] = send__rdy[2+:1];
	assign send__val[2+:1] = output_units__send__val[5];
	assign output_units__recv__msg[6] = switch_units__send__msg[6];
	assign switch_units__send__rdy[6] = output_units__recv__rdy[6];
	assign output_units__recv__val[6] = switch_units__send__val[6];
	assign send__msg[41+:41] = output_units__send__msg[6];
	assign output_units__send__rdy[6] = send__rdy[1+:1];
	assign send__val[1+:1] = output_units__send__val[6];
	assign output_units__recv__msg[7] = switch_units__send__msg[7];
	assign switch_units__send__rdy[7] = output_units__recv__rdy[7];
	assign output_units__recv__val[7] = switch_units__send__val[7];
	assign send__msg[0+:41] = output_units__send__msg[7];
	assign output_units__send__rdy[7] = send__rdy[0+:1];
	assign send__val[0+:1] = output_units__send__val[7];
endmodule
module DataMemControllerRTL__ad64bb8353c10107 (
	address_lower,
	address_upper,
	cgra_id,
	clk,
	reset,
	recv_from_noc_load_request__msg,
	recv_from_noc_load_request__rdy,
	recv_from_noc_load_request__val,
	recv_from_noc_load_response_pkt__msg,
	recv_from_noc_load_response_pkt__rdy,
	recv_from_noc_load_response_pkt__val,
	recv_from_noc_store_request__msg,
	recv_from_noc_store_request__rdy,
	recv_from_noc_store_request__val,
	recv_raddr__msg,
	recv_raddr__rdy,
	recv_raddr__val,
	recv_waddr__msg,
	recv_waddr__rdy,
	recv_waddr__val,
	recv_wdata__msg,
	recv_wdata__rdy,
	recv_wdata__val,
	send_rdata__msg,
	send_rdata__rdy,
	send_rdata__val,
	send_to_noc_load_request_pkt__msg,
	send_to_noc_load_request_pkt__rdy,
	send_to_noc_load_request_pkt__val,
	send_to_noc_load_response_pkt__msg,
	send_to_noc_load_response_pkt__rdy,
	send_to_noc_load_response_pkt__val,
	send_to_noc_store_pkt__msg,
	send_to_noc_store_pkt__rdy,
	send_to_noc_store_pkt__val
);
	reg _sv2v_0;
	input wire [7:0] address_lower;
	input wire [7:0] address_upper;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [208:0] recv_from_noc_load_request__msg;
	output reg [0:0] recv_from_noc_load_request__rdy;
	input wire [0:0] recv_from_noc_load_request__val;
	input wire [208:0] recv_from_noc_load_response_pkt__msg;
	output reg [0:0] recv_from_noc_load_response_pkt__rdy;
	input wire [0:0] recv_from_noc_load_response_pkt__val;
	input wire [208:0] recv_from_noc_store_request__msg;
	output reg [0:0] recv_from_noc_store_request__rdy;
	input wire [0:0] recv_from_noc_store_request__val;
	input wire [55:0] recv_raddr__msg;
	output reg [6:0] recv_raddr__rdy;
	input wire [6:0] recv_raddr__val;
	input wire [55:0] recv_waddr__msg;
	output reg [6:0] recv_waddr__rdy;
	input wire [6:0] recv_waddr__val;
	input wire [132:0] recv_wdata__msg;
	output reg [6:0] recv_wdata__rdy;
	input wire [6:0] recv_wdata__val;
	output reg [132:0] send_rdata__msg;
	input wire [6:0] send_rdata__rdy;
	output reg [6:0] send_rdata__val;
	output reg [208:0] send_to_noc_load_request_pkt__msg;
	input wire [0:0] send_to_noc_load_request_pkt__rdy;
	output reg [0:0] send_to_noc_load_request_pkt__val;
	output reg [208:0] send_to_noc_load_response_pkt__msg;
	input wire [0:0] send_to_noc_load_response_pkt__rdy;
	output reg [0:0] send_to_noc_load_response_pkt__val;
	output reg [208:0] send_to_noc_store_pkt__msg;
	input wire [0:0] send_to_noc_store_pkt__rdy;
	output reg [0:0] send_to_noc_store_pkt__val;
	localparam [3:0] __const__num_xbar_in_rd_ports_at_assemble_xbar_pkt = 4'd8;
	localparam [3:0] __const__num_xbar_in_wr_ports_at_assemble_xbar_pkt = 4'd8;
	localparam [2:0] __const__num_rd_tiles_at_assemble_xbar_pkt = 3'd7;
	localparam [2:0] __const__per_bank_addr_nbits_at_assemble_xbar_pkt = 3'd7;
	localparam [1:0] __const__num_banks_per_cgra_at_assemble_xbar_pkt = 2'd2;
	localparam [2:0] __const__num_wr_tiles_at_assemble_xbar_pkt = 3'd7;
	localparam [2:0] __const__num_rd_tiles_at_update_all = 3'd7;
	localparam [2:0] __const__num_wr_tiles_at_update_all = 3'd7;
	localparam [3:0] __const__num_xbar_in_rd_ports_at_update_all = 4'd8;
	localparam [3:0] __const__num_xbar_in_wr_ports_at_update_all = 4'd8;
	localparam [3:0] __const__CMD_LOAD_RESPONSE = 4'd11;
	localparam [1:0] __const__num_banks_per_cgra_at_update_all = 2'd2;
	localparam [3:0] __const__CMD_LOAD_REQUEST = 4'd10;
	localparam [3:0] __const__CMD_STORE_REQUEST = 4'd12;
	wire [0:0] idTo2d_x_lut [0:0];
	wire [0:0] idTo2d_y_lut [0:0];
	reg [40:0] rd_pkt [0:7];
	reg [40:0] wr_pkt [0:7];
	wire [0:0] memory_wrapper__clk [0:1];
	wire [0:0] memory_wrapper__reset [0:1];
	wire [40:0] memory_wrapper__recv_rd__msg [0:1];
	wire [0:0] memory_wrapper__recv_rd__rdy [0:1];
	wire [0:0] memory_wrapper__recv_rd__val [0:1];
	wire [40:0] memory_wrapper__recv_wr__msg [0:1];
	wire [0:0] memory_wrapper__recv_wr__rdy [0:1];
	wire [0:0] memory_wrapper__recv_wr__val [0:1];
	wire [40:0] memory_wrapper__send__msg [0:1];
	wire [0:0] memory_wrapper__send__rdy [0:1];
	wire [0:0] memory_wrapper__send__val [0:1];
	DataMemWrapperRTL__2fbfa40b6d07dce6 memory_wrapper__0(
		.clk(memory_wrapper__clk[0]),
		.reset(memory_wrapper__reset[0]),
		.recv_rd__msg(memory_wrapper__recv_rd__msg[0]),
		.recv_rd__rdy(memory_wrapper__recv_rd__rdy[0]),
		.recv_rd__val(memory_wrapper__recv_rd__val[0]),
		.recv_wr__msg(memory_wrapper__recv_wr__msg[0]),
		.recv_wr__rdy(memory_wrapper__recv_wr__rdy[0]),
		.recv_wr__val(memory_wrapper__recv_wr__val[0]),
		.send__msg(memory_wrapper__send__msg[0]),
		.send__rdy(memory_wrapper__send__rdy[0]),
		.send__val(memory_wrapper__send__val[0])
	);
	DataMemWrapperRTL__2fbfa40b6d07dce6 memory_wrapper__1(
		.clk(memory_wrapper__clk[1]),
		.reset(memory_wrapper__reset[1]),
		.recv_rd__msg(memory_wrapper__recv_rd__msg[1]),
		.recv_rd__rdy(memory_wrapper__recv_rd__rdy[1]),
		.recv_rd__val(memory_wrapper__recv_rd__val[1]),
		.recv_wr__msg(memory_wrapper__recv_wr__msg[1]),
		.recv_wr__rdy(memory_wrapper__recv_wr__rdy[1]),
		.recv_wr__val(memory_wrapper__recv_wr__val[1]),
		.send__msg(memory_wrapper__send__msg[1]),
		.send__rdy(memory_wrapper__send__rdy[1]),
		.send__val(memory_wrapper__send__val[1])
	);
	wire [0:0] read_crossbar__clk;
	wire [0:0] read_crossbar__reset;
	reg [327:0] read_crossbar__recv__msg;
	wire [7:0] read_crossbar__recv__rdy;
	reg [7:0] read_crossbar__recv__val;
	wire [122:0] read_crossbar__send__msg;
	reg [2:0] read_crossbar__send__rdy;
	wire [2:0] read_crossbar__send__val;
	XbarBypassQueueRTL__ae1d45679295071e read_crossbar(
		.clk(read_crossbar__clk),
		.reset(read_crossbar__reset),
		.recv__msg(read_crossbar__recv__msg),
		.recv__rdy(read_crossbar__recv__rdy),
		.recv__val(read_crossbar__recv__val),
		.send__msg(read_crossbar__send__msg),
		.send__rdy(read_crossbar__send__rdy),
		.send__val(read_crossbar__send__val)
	);
	wire [0:0] response_crossbar__clk;
	wire [0:0] response_crossbar__reset;
	reg [122:0] response_crossbar__recv__msg;
	wire [2:0] response_crossbar__recv__rdy;
	reg [2:0] response_crossbar__recv__val;
	wire [327:0] response_crossbar__send__msg;
	reg [7:0] response_crossbar__send__rdy;
	wire [7:0] response_crossbar__send__val;
	XbarBypassQueueRTL__7ec2e6ffbe66ee50 response_crossbar(
		.clk(response_crossbar__clk),
		.reset(response_crossbar__reset),
		.recv__msg(response_crossbar__recv__msg),
		.recv__rdy(response_crossbar__recv__rdy),
		.recv__val(response_crossbar__recv__val),
		.send__msg(response_crossbar__send__msg),
		.send__rdy(response_crossbar__send__rdy),
		.send__val(response_crossbar__send__val)
	);
	wire [0:0] write_crossbar__clk;
	wire [0:0] write_crossbar__reset;
	reg [327:0] write_crossbar__recv__msg;
	wire [7:0] write_crossbar__recv__rdy;
	reg [7:0] write_crossbar__recv__val;
	wire [122:0] write_crossbar__send__msg;
	reg [2:0] write_crossbar__send__rdy;
	wire [2:0] write_crossbar__send__val;
	XbarBypassQueueRTL__ae1d45679295071e write_crossbar(
		.clk(write_crossbar__clk),
		.reset(write_crossbar__reset),
		.recv__msg(write_crossbar__recv__msg),
		.recv__rdy(write_crossbar__recv__rdy),
		.recv__val(write_crossbar__recv__val),
		.send__msg(write_crossbar__send__msg),
		.send__rdy(write_crossbar__send__rdy),
		.send__val(write_crossbar__send__val)
	);
	reg [7:0] __tmpvar__assemble_xbar_pkt_recv_raddr;
	reg [1:0] __tmpvar__assemble_xbar_pkt_bank_index_load_local;
	reg [7:0] __tmpvar__assemble_xbar_pkt_recv_raddr_from_noc;
	reg [1:0] __tmpvar__assemble_xbar_pkt_bank_index_load_from_noc;
	reg [7:0] __tmpvar__assemble_xbar_pkt_recv_waddr;
	reg [1:0] __tmpvar__assemble_xbar_pkt_bank_index_store_local;
	reg [7:0] __tmpvar__assemble_xbar_pkt_recv_waddr_from_noc;
	reg [18:0] __tmpvar__assemble_xbar_pkt_recv_wdata_from_noc;
	reg [1:0] __tmpvar__assemble_xbar_pkt_bank_index_store_from_noc;
	reg [0:0] __tmpvar__update_all_from_cgra_id;
	reg [4:0] __tmpvar__update_all_from_tile_id;
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : assemble_xbar_pkt
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_xbar_in_rd_ports_at_assemble_xbar_pkt; i = i + 1'd1)
				rd_pkt[sv2v_cast_3(i)] = {sv2v_cast_3(i), 35'h000000000, sv2v_cast_3(i)};
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_xbar_in_wr_ports_at_assemble_xbar_pkt; i = i + 1'd1)
				wr_pkt[sv2v_cast_3(i)] = {sv2v_cast_3(i), 35'h000000000, sv2v_cast_3(i)};
		end
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_rd_tiles_at_assemble_xbar_pkt; i = i + 1'd1)
				begin
					__tmpvar__assemble_xbar_pkt_recv_raddr = recv_raddr__msg[(6 - sv2v_cast_3(i)) * 8+:8];
					if ((__tmpvar__assemble_xbar_pkt_recv_raddr >= address_lower) & (__tmpvar__assemble_xbar_pkt_recv_raddr <= address_upper))
						__tmpvar__assemble_xbar_pkt_bank_index_load_local = sv2v_cast_2((__tmpvar__assemble_xbar_pkt_recv_raddr - address_lower) >> __const__per_bank_addr_nbits_at_assemble_xbar_pkt);
					else
						__tmpvar__assemble_xbar_pkt_bank_index_load_local = 2'd2;
					rd_pkt[sv2v_cast_3(i)] = {sv2v_cast_3(i), __tmpvar__assemble_xbar_pkt_bank_index_load_local, __tmpvar__assemble_xbar_pkt_recv_raddr, 19'h00000, cgra_id, 5'd0, sv2v_cast_3(i)};
				end
		end
		__tmpvar__assemble_xbar_pkt_recv_raddr_from_noc = recv_from_noc_load_request__msg[154-:8];
		if ((__tmpvar__assemble_xbar_pkt_recv_raddr_from_noc >= address_lower) & (__tmpvar__assemble_xbar_pkt_recv_raddr_from_noc <= address_upper))
			__tmpvar__assemble_xbar_pkt_bank_index_load_from_noc = sv2v_cast_2((__tmpvar__assemble_xbar_pkt_recv_raddr_from_noc - address_lower) >> __const__per_bank_addr_nbits_at_assemble_xbar_pkt);
		else
			__tmpvar__assemble_xbar_pkt_bank_index_load_from_noc = 2'd2;
		rd_pkt[__const__num_rd_tiles_at_assemble_xbar_pkt] = {__const__num_rd_tiles_at_assemble_xbar_pkt, __tmpvar__assemble_xbar_pkt_bank_index_load_from_noc, __tmpvar__assemble_xbar_pkt_recv_raddr_from_noc, 19'h00000, recv_from_noc_load_request__msg[208], recv_from_noc_load_request__msg[202-:5], recv_from_noc_load_request__msg[192-:3]};
		begin : sv2v_autoblock_4
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_wr_tiles_at_assemble_xbar_pkt; i = i + 1'd1)
				begin
					__tmpvar__assemble_xbar_pkt_recv_waddr = recv_waddr__msg[(6 - sv2v_cast_3(i)) * 8+:8];
					if ((__tmpvar__assemble_xbar_pkt_recv_waddr >= address_lower) & (__tmpvar__assemble_xbar_pkt_recv_waddr <= address_upper))
						__tmpvar__assemble_xbar_pkt_bank_index_store_local = sv2v_cast_2((__tmpvar__assemble_xbar_pkt_recv_waddr - address_lower) >> __const__per_bank_addr_nbits_at_assemble_xbar_pkt);
					else
						__tmpvar__assemble_xbar_pkt_bank_index_store_local = 2'd2;
					wr_pkt[sv2v_cast_3(i)] = {sv2v_cast_3(i), __tmpvar__assemble_xbar_pkt_bank_index_store_local, __tmpvar__assemble_xbar_pkt_recv_waddr, recv_wdata__msg[(6 - sv2v_cast_3(i)) * 19+:19], 6'h00, sv2v_cast_3(i)};
				end
		end
		__tmpvar__assemble_xbar_pkt_recv_waddr_from_noc = recv_from_noc_store_request__msg[154-:8];
		__tmpvar__assemble_xbar_pkt_recv_wdata_from_noc = recv_from_noc_store_request__msg[173-:19];
		if ((__tmpvar__assemble_xbar_pkt_recv_waddr_from_noc >= address_lower) & (__tmpvar__assemble_xbar_pkt_recv_waddr_from_noc <= address_upper))
			__tmpvar__assemble_xbar_pkt_bank_index_store_from_noc = sv2v_cast_2((__tmpvar__assemble_xbar_pkt_recv_waddr_from_noc - address_lower) >> __const__per_bank_addr_nbits_at_assemble_xbar_pkt);
		else
			__tmpvar__assemble_xbar_pkt_bank_index_store_from_noc = 2'd2;
		wr_pkt[__const__num_wr_tiles_at_assemble_xbar_pkt] = {__const__num_wr_tiles_at_assemble_xbar_pkt, __tmpvar__assemble_xbar_pkt_bank_index_store_from_noc, __tmpvar__assemble_xbar_pkt_recv_waddr_from_noc, __tmpvar__assemble_xbar_pkt_recv_wdata_from_noc, 6'h00, __const__num_wr_tiles_at_assemble_xbar_pkt};
	end
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : update_all
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_5
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_rd_tiles_at_update_all; i = i + 1'd1)
				recv_raddr__rdy[6 - sv2v_cast_3(i)+:1] = 1'd0;
		end
		recv_from_noc_load_request__rdy = 1'd0;
		begin : sv2v_autoblock_6
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_wr_tiles_at_update_all; i = i + 1'd1)
				recv_waddr__rdy[6 - sv2v_cast_3(i)+:1] = 1'd0;
		end
		recv_from_noc_store_request__rdy = 1'd0;
		begin : sv2v_autoblock_7
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_rd_tiles_at_update_all; i = i + 1'd1)
				begin
					send_rdata__val[6 - sv2v_cast_3(i)+:1] = 1'd0;
					send_rdata__msg[(6 - sv2v_cast_3(i)) * 19+:19] = 19'h00000;
				end
		end
		send_to_noc_load_response_pkt__val = 1'd0;
		send_to_noc_load_response_pkt__msg = 209'h00000000000000000000000000000000000000000000000000000;
		begin : sv2v_autoblock_8
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_wr_tiles_at_update_all; i = i + 1'd1)
				recv_wdata__rdy[6 - sv2v_cast_3(i)+:1] = 1'd0;
		end
		send_to_noc_store_pkt__msg = 209'h00000000000000000000000000000000000000000000000000000;
		send_to_noc_store_pkt__val = 1'd0;
		begin : sv2v_autoblock_9
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_xbar_in_rd_ports_at_update_all; i = i + 1'd1)
				begin
					read_crossbar__recv__val[7 - sv2v_cast_3(i)+:1] = 1'd0;
					read_crossbar__recv__msg[(7 - sv2v_cast_3(i)) * 41+:41] = 41'h00000000000;
				end
		end
		recv_from_noc_load_response_pkt__rdy = 1'd0;
		begin : sv2v_autoblock_10
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_xbar_in_wr_ports_at_update_all; i = i + 1'd1)
				begin
					write_crossbar__recv__val[7 - sv2v_cast_3(i)+:1] = 1'd0;
					write_crossbar__recv__msg[(7 - sv2v_cast_3(i)) * 41+:41] = 41'h00000000000;
				end
		end
		send_to_noc_load_request_pkt__msg = 209'h00000000000000000000000000000000000000000000000000000;
		send_to_noc_load_request_pkt__val = 1'd0;
		begin : sv2v_autoblock_11
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_rd_tiles_at_update_all; i = i + 1'd1)
				begin
					read_crossbar__recv__val[7 - sv2v_cast_3(i)+:1] = recv_raddr__val[6 - sv2v_cast_3(i)+:1];
					read_crossbar__recv__msg[(7 - sv2v_cast_3(i)) * 41+:41] = rd_pkt[sv2v_cast_3(i)];
					recv_raddr__rdy[6 - sv2v_cast_3(i)+:1] = read_crossbar__recv__rdy[7 - sv2v_cast_3(i)+:1];
				end
		end
		read_crossbar__recv__val[7 - __const__num_rd_tiles_at_update_all+:1] = recv_from_noc_load_request__val;
		read_crossbar__recv__msg[(7 - __const__num_rd_tiles_at_update_all) * 41+:41] = rd_pkt[__const__num_rd_tiles_at_update_all];
		recv_from_noc_load_request__rdy = read_crossbar__recv__rdy[7 - __const__num_rd_tiles_at_update_all+:1];
		begin : sv2v_autoblock_12
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_wr_tiles_at_update_all; i = i + 1'd1)
				begin
					write_crossbar__recv__val[7 - sv2v_cast_3(i)+:1] = recv_waddr__val[6 - sv2v_cast_3(i)+:1];
					write_crossbar__recv__msg[(7 - sv2v_cast_3(i)) * 41+:41] = wr_pkt[sv2v_cast_3(i)];
					recv_waddr__rdy[6 - sv2v_cast_3(i)+:1] = write_crossbar__recv__rdy[7 - sv2v_cast_3(i)+:1];
					recv_wdata__rdy[6 - sv2v_cast_3(i)+:1] = write_crossbar__recv__rdy[7 - sv2v_cast_3(i)+:1];
				end
		end
		write_crossbar__recv__val[7 - __const__num_wr_tiles_at_update_all+:1] = recv_from_noc_store_request__val;
		write_crossbar__recv__msg[(7 - __const__num_wr_tiles_at_update_all) * 41+:41] = wr_pkt[__const__num_wr_tiles_at_update_all];
		recv_from_noc_store_request__rdy = write_crossbar__recv__rdy[7 - __const__num_wr_tiles_at_update_all+:1];
		begin : sv2v_autoblock_13
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_xbar_in_rd_ports_at_update_all; i = i + 1'd1)
				if (sv2v_cast_3(i) < __const__num_rd_tiles_at_update_all) begin
					send_rdata__msg[(6 - sv2v_cast_3(i)) * 19+:19] = response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 27-:19];
					send_rdata__val[6 - sv2v_cast_3(i)+:1] = response_crossbar__send__val[7 - sv2v_cast_3(i)+:1];
					response_crossbar__send__rdy[7 - sv2v_cast_3(i)+:1] = send_rdata__rdy[6 - sv2v_cast_3(i)+:1];
				end
				else begin
					__tmpvar__update_all_from_cgra_id = response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 8];
					__tmpvar__update_all_from_tile_id = response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 7-:5];
					send_to_noc_load_response_pkt__msg = {cgra_id, __tmpvar__update_all_from_cgra_id, idTo2d_x_lut[cgra_id], idTo2d_y_lut[cgra_id], idTo2d_x_lut[__tmpvar__update_all_from_cgra_id], idTo2d_y_lut[__tmpvar__update_all_from_cgra_id], 5'd0, __tmpvar__update_all_from_tile_id, response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 2-:3], 10'h000, sv2v_cast_6(__const__CMD_LOAD_RESPONSE), response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 27-:19], response_crossbar__send__msg[((7 - sv2v_cast_3(i)) * 41) + 35-:8], 147'h0000000000000000000000000000000000000};
					send_to_noc_load_response_pkt__val = response_crossbar__send__val[7 - sv2v_cast_3(i)+:1];
					response_crossbar__send__rdy[7 - sv2v_cast_3(i)+:1] = send_to_noc_load_response_pkt__rdy;
				end
		end
		send_to_noc_load_request_pkt__msg = {cgra_id, 1'd0, idTo2d_x_lut[cgra_id], idTo2d_y_lut[cgra_id], 12'h000, read_crossbar__send__msg[((2 - __const__num_banks_per_cgra_at_update_all) * 41) + 40-:3], 10'h000, sv2v_cast_6(__const__CMD_LOAD_REQUEST), 19'd0, read_crossbar__send__msg[((2 - __const__num_banks_per_cgra_at_update_all) * 41) + 35-:8], 147'h0000000000000000000000000000000000000};
		send_to_noc_load_request_pkt__val = read_crossbar__send__val[2 - __const__num_banks_per_cgra_at_update_all+:1];
		recv_from_noc_load_response_pkt__rdy = response_crossbar__recv__rdy[2 - __const__num_banks_per_cgra_at_update_all+:1];
		response_crossbar__recv__val[2 - __const__num_banks_per_cgra_at_update_all+:1] = recv_from_noc_load_response_pkt__val;
		response_crossbar__recv__msg[(2 - __const__num_banks_per_cgra_at_update_all) * 41+:41] = {__const__num_banks_per_cgra_at_update_all, recv_from_noc_load_response_pkt__msg[192-:3], recv_from_noc_load_response_pkt__msg[154-:8], recv_from_noc_load_response_pkt__msg[173-:19], recv_from_noc_load_response_pkt__msg[208], recv_from_noc_load_response_pkt__msg[202-:5], 3'd0};
		read_crossbar__send__rdy[2 - __const__num_banks_per_cgra_at_update_all+:1] = send_to_noc_load_request_pkt__rdy;
		send_to_noc_store_pkt__msg = {cgra_id, 1'd0, idTo2d_x_lut[cgra_id], idTo2d_y_lut[cgra_id], 12'h000, write_crossbar__send__msg[((2 - __const__num_banks_per_cgra_at_update_all) * 41) + 40-:3], 10'h000, sv2v_cast_6(__const__CMD_STORE_REQUEST), write_crossbar__send__msg[((2 - __const__num_banks_per_cgra_at_update_all) * 41) + 27-:19], write_crossbar__send__msg[((2 - __const__num_banks_per_cgra_at_update_all) * 41) + 35-:8], 147'h0000000000000000000000000000000000000};
		send_to_noc_store_pkt__val = write_crossbar__send__val[2 - __const__num_banks_per_cgra_at_update_all+:1];
		write_crossbar__send__rdy[2 - __const__num_banks_per_cgra_at_update_all+:1] = send_to_noc_store_pkt__rdy;
	end
	assign memory_wrapper__clk[0] = clk;
	assign memory_wrapper__reset[0] = reset;
	assign memory_wrapper__clk[1] = clk;
	assign memory_wrapper__reset[1] = reset;
	assign read_crossbar__clk = clk;
	assign read_crossbar__reset = reset;
	assign write_crossbar__clk = clk;
	assign write_crossbar__reset = reset;
	assign response_crossbar__clk = clk;
	assign response_crossbar__reset = reset;
	assign idTo2d_x_lut[0] = 1'd0;
	assign idTo2d_y_lut[0] = 1'd0;
	assign memory_wrapper__recv_rd__msg[0] = read_crossbar__send__msg[82+:41];
	wire [1:1] sv2v_tmp_58D3A;
	assign sv2v_tmp_58D3A = memory_wrapper__recv_rd__rdy[0];
	always @(*) read_crossbar__send__rdy[2+:1] = sv2v_tmp_58D3A;
	assign memory_wrapper__recv_rd__val[0] = read_crossbar__send__val[2+:1];
	assign memory_wrapper__recv_wr__msg[0] = write_crossbar__send__msg[82+:41];
	wire [1:1] sv2v_tmp_C29BC;
	assign sv2v_tmp_C29BC = memory_wrapper__recv_wr__rdy[0];
	always @(*) write_crossbar__send__rdy[2+:1] = sv2v_tmp_C29BC;
	assign memory_wrapper__recv_wr__val[0] = write_crossbar__send__val[2+:1];
	wire [41:1] sv2v_tmp_821F2;
	assign sv2v_tmp_821F2 = memory_wrapper__send__msg[0];
	always @(*) response_crossbar__recv__msg[82+:41] = sv2v_tmp_821F2;
	assign memory_wrapper__send__rdy[0] = response_crossbar__recv__rdy[2+:1];
	wire [1:1] sv2v_tmp_2A2E2;
	assign sv2v_tmp_2A2E2 = memory_wrapper__send__val[0];
	always @(*) response_crossbar__recv__val[2+:1] = sv2v_tmp_2A2E2;
	assign memory_wrapper__recv_rd__msg[1] = read_crossbar__send__msg[41+:41];
	wire [1:1] sv2v_tmp_65350;
	assign sv2v_tmp_65350 = memory_wrapper__recv_rd__rdy[1];
	always @(*) read_crossbar__send__rdy[1+:1] = sv2v_tmp_65350;
	assign memory_wrapper__recv_rd__val[1] = read_crossbar__send__val[1+:1];
	assign memory_wrapper__recv_wr__msg[1] = write_crossbar__send__msg[41+:41];
	wire [1:1] sv2v_tmp_325FF;
	assign sv2v_tmp_325FF = memory_wrapper__recv_wr__rdy[1];
	always @(*) write_crossbar__send__rdy[1+:1] = sv2v_tmp_325FF;
	assign memory_wrapper__recv_wr__val[1] = write_crossbar__send__val[1+:1];
	wire [41:1] sv2v_tmp_272F2;
	assign sv2v_tmp_272F2 = memory_wrapper__send__msg[1];
	always @(*) response_crossbar__recv__msg[41+:41] = sv2v_tmp_272F2;
	assign memory_wrapper__send__rdy[1] = response_crossbar__recv__rdy[1+:1];
	wire [1:1] sv2v_tmp_2E1A3;
	assign sv2v_tmp_2E1A3 = memory_wrapper__send__val[1];
	always @(*) response_crossbar__recv__val[1+:1] = sv2v_tmp_2E1A3;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__a769b4643274970f (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [3:0] raddr;
	output reg [18:0] rdata;
	input wire [0:0] reset;
	input wire [3:0] waddr;
	input wire [18:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [18:0] regs [0:15];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 19+:19] = regs[raddr[sv2v_cast_1(i) * 4+:4]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 4+:4]] <= wdata[sv2v_cast_1(i) * 19+:19];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module ConstQueueDynamicRTL__74d089d6856f632e (
	clear,
	clk,
	ctrl_proceed,
	reset,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	send_const__msg,
	send_const__rdy,
	send_const__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] ctrl_proceed;
	input wire [0:0] reset;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	output wire [18:0] send_const__msg;
	input wire [0:0] send_const__rdy;
	output reg [0:0] send_const__val;
	localparam [4:0] __const__const_mem_size_at_load_const = 5'd16;
	localparam [4:0] __const__const_mem_size_at_update_wr_cur = 5'd16;
	reg [3:0] rd_cur;
	reg [4:0] wr_cur;
	wire [0:0] reg_file__clk;
	wire [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [0:0] __tmpvar__load_const_not_full;
	reg [0:0] __tmpvar__update_wr_cur_not_full;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : load_const
		if (_sv2v_0)
			;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__load_const_not_full = wr_cur < __const__const_mem_size_at_load_const;
		recv_const__rdy = __tmpvar__load_const_not_full;
		if (recv_const__val & __tmpvar__load_const_not_full) begin
			reg_file__waddr[1'd0 * 4+:4] = sv2v_cast_4(wr_cur);
			reg_file__wdata[1'd0 * 19+:19] = recv_const__msg;
			reg_file__wen[1'd0+:1] = 1'd1;
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		if ({1'b0, rd_cur} < wr_cur)
			send_const__val = 1'd1;
		else
			send_const__val = 1'd0;
	end
	always @(posedge clk) begin : update_rd_cur
		if (reset | clear)
			rd_cur <= 4'd0;
		else if (send_const__rdy & ctrl_proceed) begin
			if ({1'b0, rd_cur} < (wr_cur - 5'd1))
				rd_cur <= rd_cur + 4'd1;
			else
				rd_cur <= 4'd0;
		end
	end
	always @(posedge clk) begin : update_wr_cur
		__tmpvar__update_wr_cur_not_full = wr_cur < __const__const_mem_size_at_update_wr_cur;
		if (reset | clear)
			wr_cur <= 5'd0;
		else if (recv_const__val & __tmpvar__update_wr_cur_not_full)
			wr_cur <= wr_cur + 5'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	assign send_const__msg = reg_file__rdata[0+:19];
	assign reg_file__raddr[0+:4] = rd_cur;
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__181b4f9a677c206f (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [179:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [179:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [179:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 180+:180] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 180+:180];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__8bffdfb30065a3a4 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [179:0] recv_msg;
	input wire [0:0] reset;
	output wire [179:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [179:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [179:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__181b4f9a677c206f rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:180];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:180] = recv_msg;
endmodule
module NormalQueueRTL__8bffdfb30065a3a4 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [179:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [179:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [179:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [179:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__8bffdfb30065a3a4 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module RegisterFile__45864fee1f65a2c0 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [3:0] raddr;
	output reg [142:0] rdata;
	input wire [0:0] reset;
	input wire [3:0] waddr;
	input wire [142:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [142:0] regs [0:15];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 143+:143] = regs[raddr[sv2v_cast_1(i) * 4+:4]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i) * 4+:4]] <= wdata[sv2v_cast_1(i) * 143+:143];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module CtrlMemDynamicRTL__8a2d65fb454003f3 (
	cgra_id,
	clk,
	ctrl_addr_outport,
	prologue_count_outport_fu,
	prologue_count_outport_fu_crossbar,
	prologue_count_outport_routing_crossbar,
	reset,
	tile_id,
	recv_from_element__msg,
	recv_from_element__rdy,
	recv_from_element__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_ctrl__msg,
	send_ctrl__rdy,
	send_ctrl__val,
	send_pkt_to_controller__msg,
	send_pkt_to_controller__rdy,
	send_pkt_to_controller__val,
	send_to_element__msg,
	send_to_element__rdy,
	send_to_element__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	output reg [3:0] ctrl_addr_outport;
	output reg [2:0] prologue_count_outport_fu;
	output reg [95:0] prologue_count_outport_fu_crossbar;
	output reg [575:0] prologue_count_outport_routing_crossbar;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [179:0] recv_from_element__msg;
	output wire [0:0] recv_from_element__rdy;
	input wire [0:0] recv_from_element__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output wire [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output wire [142:0] send_ctrl__msg;
	input wire [0:0] send_ctrl__rdy;
	output reg [0:0] send_ctrl__val;
	output reg [204:0] send_pkt_to_controller__msg;
	input wire [0:0] send_pkt_to_controller__rdy;
	output reg [0:0] send_pkt_to_controller__val;
	output reg [179:0] send_to_element__msg;
	input wire [0:0] send_to_element__rdy;
	output reg [0:0] send_to_element__val;
	localparam [2:0] __const__num_fu_inports_at_update_msg = 3'd4;
	localparam [3:0] __const__num_routing_outports_at_update_msg = 4'd12;
	localparam [1:0] __const__CMD_CONFIG = 2'd3;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	localparam [4:0] __const__CMD_CONFIG_LOOP_LOWER = 5'd28;
	localparam [4:0] __const__CMD_CONFIG_LOOP_UPPER = 5'd29;
	localparam [4:0] __const__CMD_CONFIG_LOOP_STEP = 5'd30;
	localparam [4:0] __const__CMD_UPDATE_COUNTER_SHADOW_VALUE = 5'd26;
	localparam [4:0] __const__CMD_RESET_LEAF_COUNTER = 5'd27;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU = 3'd4;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR = 3'd5;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR = 3'd6;
	localparam [0:0] __const__CMD_LAUNCH = 1'd0;
	localparam [1:0] __const__CMD_TERMINATE = 2'd2;
	localparam [0:0] __const__CMD_PAUSE = 1'd1;
	localparam [4:0] __const__CMD_PRESERVE = 5'd22;
	localparam [3:0] __const__CMD_RESUME = 4'd15;
	localparam [2:0] __const__CMD_CONFIG_TOTAL_CTRL_COUNT = 3'd7;
	localparam [3:0] __const__CMD_CONFIG_COUNT_PER_ITER = 4'd8;
	localparam [3:0] __const__CMD_CONFIG_CTRL_LOWER_BOUND = 4'd9;
	localparam [4:0] __const__CMD_RECORD_PHI_ADDR = 5'd16;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_START_ADDR = 5'd23;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_STRIDE = 5'd24;
	localparam [4:0] __const__CMD_CONFIG_STREAMING_LD_END_ADDR = 5'd25;
	localparam [4:0] __const__num_tiles_at_update_send_pkt_to_controller = 5'd16;
	localparam [3:0] __const__CMD_COMPLETE = 4'd14;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_raddr_and_fu_prologue = 5'd16;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_outport = 5'd16;
	localparam [3:0] __const__num_routing_xbar_inports_at_update_prologue_outport = 4'd12;
	localparam [1:0] __const__num_fu_outports_at_update_prologue_outport = 2'd2;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_reg = 5'd16;
	localparam [3:0] __const__num_routing_xbar_inports_at_update_prologue_reg = 4'd12;
	localparam [1:0] __const__num_fu_outports_at_update_prologue_reg = 2'd2;
	localparam [2:0] __const__ctrl_count_per_iter_at_update_ctrl_count_per_iter = 3'd4;
	localparam [2:0] __const__total_ctrl_steps_at_update_total_ctrl_steps = 3'd4;
	reg [3:0] ctrl_count_lower_bound;
	reg [2:0] ctrl_count_per_iter_val;
	reg [4:0] ctrl_count_upper_bound;
	reg [2:0] prologue_count_reg_fu [0:15];
	reg [2:0] prologue_count_reg_fu_crossbar [0:15][0:1];
	reg [2:0] prologue_count_reg_routing_crossbar [0:15][0:11];
	reg [0:0] sent_complete;
	reg [0:0] start_iterate_ctrl;
	reg [10:0] times;
	reg [10:0] total_ctrl_steps_val;
	wire [0:0] recv_from_element_queue__clk;
	wire [1:0] recv_from_element_queue__count;
	wire [0:0] recv_from_element_queue__reset;
	wire [179:0] recv_from_element_queue__recv__msg;
	wire [0:0] recv_from_element_queue__recv__rdy;
	wire [0:0] recv_from_element_queue__recv__val;
	wire [179:0] recv_from_element_queue__send__msg;
	reg [0:0] recv_from_element_queue__send__rdy;
	wire [0:0] recv_from_element_queue__send__val;
	NormalQueueRTL__8bffdfb30065a3a4 recv_from_element_queue(
		.clk(recv_from_element_queue__clk),
		.count(recv_from_element_queue__count),
		.reset(recv_from_element_queue__reset),
		.recv__msg(recv_from_element_queue__recv__msg),
		.recv__rdy(recv_from_element_queue__recv__rdy),
		.recv__val(recv_from_element_queue__recv__val),
		.send__msg(recv_from_element_queue__send__msg),
		.send__rdy(recv_from_element_queue__send__rdy),
		.send__val(recv_from_element_queue__send__val)
	);
	wire [0:0] recv_pkt_from_controller_queue__clk;
	wire [1:0] recv_pkt_from_controller_queue__count;
	wire [0:0] recv_pkt_from_controller_queue__reset;
	wire [204:0] recv_pkt_from_controller_queue__recv__msg;
	wire [0:0] recv_pkt_from_controller_queue__recv__rdy;
	wire [0:0] recv_pkt_from_controller_queue__recv__val;
	wire [204:0] recv_pkt_from_controller_queue__send__msg;
	reg [0:0] recv_pkt_from_controller_queue__send__rdy;
	wire [0:0] recv_pkt_from_controller_queue__send__val;
	NormalQueueRTL__0a29fdf63eb28e40 recv_pkt_from_controller_queue(
		.clk(recv_pkt_from_controller_queue__clk),
		.count(recv_pkt_from_controller_queue__count),
		.reset(recv_pkt_from_controller_queue__reset),
		.recv__msg(recv_pkt_from_controller_queue__recv__msg),
		.recv__rdy(recv_pkt_from_controller_queue__recv__rdy),
		.recv__val(recv_pkt_from_controller_queue__recv__val),
		.send__msg(recv_pkt_from_controller_queue__send__msg),
		.send__rdy(recv_pkt_from_controller_queue__send__rdy),
		.send__val(recv_pkt_from_controller_queue__send__val)
	);
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [142:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [142:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__45864fee1f65a2c0 reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [3:0] __tmpvar__update_prologue_reg_temp_routing_crossbar_in;
	reg [1:0] __tmpvar__update_prologue_reg_temp_fu_crossbar_in;
	always @(*) begin : update_ctrl_addr_outport
		if (_sv2v_0)
			;
		ctrl_addr_outport = reg_file__raddr[1'd0 * 4+:4];
	end
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : update_msg
		if (_sv2v_0)
			;
		recv_pkt_from_controller_queue__send__rdy = 1'd0;
		send_to_element__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_element__val = 1'd0;
		reg_file__wen[1'd0+:1] = 1'd0;
		reg_file__waddr[1'd0 * 4+:4] = recv_pkt_from_controller_queue__send__msg[3-:4];
		reg_file__wdata[(1'd0 * 143) + 142-:7] = 7'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_fu_inports_at_update_msg; i = i + 1'd1)
				begin
					reg_file__wdata[(1'd0 * 143) + (124 + (sv2v_cast_2(i) * 3))+:3] = 3'd0;
					reg_file__wdata[(1'd0 * 143) + (40 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[44 + (sv2v_cast_2(i) * 2)+:2];
					reg_file__wdata[(1'd0 * 143) + (24 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[28 + (sv2v_cast_2(i) * 4)+:4];
					reg_file__wdata[(1'd0 * 143) + (16 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[20 + (sv2v_cast_2(i) * 2)+:2];
					reg_file__wdata[(1'd0 * 143) + (0 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[4 + (sv2v_cast_2(i) * 4)+:4];
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_routing_outports_at_update_msg; i = i + 1'd1)
				begin
					reg_file__wdata[(1'd0 * 143) + (76 + (sv2v_cast_4(i) * 4))+:4] = 4'd0;
					reg_file__wdata[(1'd0 * 143) + (52 + (sv2v_cast_4(i) * 2))+:2] = 2'd0;
				end
		end
		reg_file__wdata[(1'd0 * 143) + 51-:3] = recv_pkt_from_controller_queue__send__msg[55-:3];
		reg_file__wdata[(1'd0 * 143) + 48] = 1'd0;
		if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG))) begin
			reg_file__wen[1'd0+:1] = 1'd1;
			reg_file__waddr[1'd0 * 4+:4] = recv_pkt_from_controller_queue__send__msg[3-:4];
			reg_file__wdata[(1'd0 * 143) + 142-:7] = recv_pkt_from_controller_queue__send__msg[146-:7];
			begin : sv2v_autoblock_3
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_fu_inports_at_update_msg; i = i + 1'd1)
					begin
						reg_file__wdata[(1'd0 * 143) + (124 + (sv2v_cast_2(i) * 3))+:3] = recv_pkt_from_controller_queue__send__msg[128 + (sv2v_cast_2(i) * 3)+:3];
						reg_file__wdata[(1'd0 * 143) + (40 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[44 + (sv2v_cast_2(i) * 2)+:2];
						reg_file__wdata[(1'd0 * 143) + (24 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[28 + (sv2v_cast_2(i) * 4)+:4];
						reg_file__wdata[(1'd0 * 143) + (16 + (sv2v_cast_2(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[20 + (sv2v_cast_2(i) * 2)+:2];
						reg_file__wdata[(1'd0 * 143) + (0 + (sv2v_cast_2(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[4 + (sv2v_cast_2(i) * 4)+:4];
					end
			end
			begin : sv2v_autoblock_4
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_routing_outports_at_update_msg; i = i + 1'd1)
					begin
						reg_file__wdata[(1'd0 * 143) + (76 + (sv2v_cast_4(i) * 4))+:4] = recv_pkt_from_controller_queue__send__msg[80 + (sv2v_cast_4(i) * 4)+:4];
						reg_file__wdata[(1'd0 * 143) + (52 + (sv2v_cast_4(i) * 2))+:2] = recv_pkt_from_controller_queue__send__msg[56 + (sv2v_cast_4(i) * 2)+:2];
					end
			end
			reg_file__wdata[(1'd0 * 143) + 51-:3] = recv_pkt_from_controller_queue__send__msg[55-:3];
			reg_file__wdata[(1'd0 * 143) + 48] = recv_pkt_from_controller_queue__send__msg[52];
		end
		else if (recv_pkt_from_controller_queue__send__val & (((((((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_UPDATE_COUNTER_SHADOW_VALUE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESET_LEAF_COUNTER)))) begin
			send_to_element__msg = recv_pkt_from_controller_queue__send__msg[179-:180];
			send_to_element__val = 1'd1;
		end
		if (((((((((((((((((((((((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_PAUSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_PRESERVE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RECORD_PHI_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_START_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_STRIDE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_STREAMING_LD_END_ADDR))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_UPDATE_COUNTER_SHADOW_VALUE))) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESET_LEAF_COUNTER)))
			recv_pkt_from_controller_queue__send__rdy = 1'd1;
	end
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : update_prologue_outport
		if (_sv2v_0)
			;
		prologue_count_outport_fu = prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]];
		begin : sv2v_autoblock_5
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_outport; addr = addr + 1'd1)
				begin
					begin : sv2v_autoblock_6
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_routing_xbar_inports_at_update_prologue_outport; i = i + 1'd1)
							prologue_count_outport_routing_crossbar[(((15 - sv2v_cast_4(addr)) * 12) + (11 - sv2v_cast_4(i))) * 3+:3] = prologue_count_reg_routing_crossbar[sv2v_cast_4(addr)][sv2v_cast_4(i)];
					end
					begin : sv2v_autoblock_7
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_fu_outports_at_update_prologue_outport; i = i + 1'd1)
							prologue_count_outport_fu_crossbar[(((15 - sv2v_cast_4(addr)) * 2) + (1 - sv2v_cast_1(i))) * 3+:3] = prologue_count_reg_fu_crossbar[sv2v_cast_4(addr)][sv2v_cast_1(i)];
					end
				end
		end
	end
	always @(*) begin : update_send_ctrl
		if (_sv2v_0)
			;
		send_ctrl__val = 1'd0;
		if (start_iterate_ctrl == 1'd1) begin
			if (sent_complete)
				send_ctrl__val = 1'd0;
			else if (((total_ctrl_steps_val > 11'd0) & (times == total_ctrl_steps_val)) | (reg_file__rdata[(1'd0 * 143) + 142-:7] == __const__OPT_START))
				send_ctrl__val = 1'd0;
			else
				send_ctrl__val = 1'd1;
		end
		if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE)))
			send_ctrl__val = 1'd0;
	end
	always @(*) begin : update_send_pkt_to_controller
		if (_sv2v_0)
			;
		send_pkt_to_controller__val = 1'd0;
		send_pkt_to_controller__msg = {5'd0, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, sv2v_cast_6(__const__CMD_COMPLETE), 174'h00000000000000000000000000000000000000000000};
		recv_from_element_queue__send__rdy = 1'd0;
		if (start_iterate_ctrl == 1'd1) begin
			if (recv_from_element_queue__send__val & ~sent_complete) begin
				send_pkt_to_controller__msg = {tile_id, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, recv_from_element_queue__send__msg};
				send_pkt_to_controller__val = 1'd1;
				recv_from_element_queue__send__rdy = send_pkt_to_controller__rdy;
			end
			else if (((total_ctrl_steps_val > 11'd0) & (times == total_ctrl_steps_val)) | (reg_file__rdata[(1'd0 * 143) + 142-:7] == __const__OPT_START)) begin
				if (((~sent_complete & (total_ctrl_steps_val > 11'd0)) & (times == total_ctrl_steps_val)) & start_iterate_ctrl) begin
					send_pkt_to_controller__msg = {tile_id, __const__num_tiles_at_update_send_pkt_to_controller, 15'h0000, sv2v_cast_6(__const__CMD_COMPLETE), 174'h00000000000000000000000000000000000000000000};
					send_pkt_to_controller__val = 1'd1;
				end
			end
		end
	end
	always @(*) begin : update_upper_bound
		if (_sv2v_0)
			;
		ctrl_count_upper_bound = {1'b0, ctrl_count_lower_bound} + {{2 {1'b0}}, ctrl_count_per_iter_val};
	end
	always @(posedge clk) begin : issue_complete
		if (reset)
			sent_complete <= 1'd0;
		else if ((send_pkt_to_controller__val & send_pkt_to_controller__rdy) & (send_pkt_to_controller__msg[179-:6] == sv2v_cast_6(__const__CMD_COMPLETE)))
			sent_complete <= 1'd1;
		else if (recv_pkt_from_controller_queue__send__val & ((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME))))
			sent_complete <= 1'd0;
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(posedge clk) begin : update_ctrl_count_per_iter
		if (reset)
			ctrl_count_per_iter_val <= 3'd4;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER)))
			ctrl_count_per_iter_val <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_lower_bound
		if (reset)
			ctrl_count_lower_bound <= 4'd0;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND)))
			ctrl_count_lower_bound <= sv2v_cast_4(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_prologue_reg
		if (reset) begin : sv2v_autoblock_8
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_reg; addr = addr + 1'd1)
				begin
					begin : sv2v_autoblock_9
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_routing_xbar_inports_at_update_prologue_reg; i = i + 1'd1)
							prologue_count_reg_routing_crossbar[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= 3'd0;
					end
					begin : sv2v_autoblock_10
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_fu_outports_at_update_prologue_reg; i = i + 1'd1)
							prologue_count_reg_fu_crossbar[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= 3'd0;
					end
				end
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) begin
			__tmpvar__update_prologue_reg_temp_routing_crossbar_in = recv_pkt_from_controller_queue__send__msg[80 + (4'd0 * 4)+:4];
			if (__tmpvar__update_prologue_reg_temp_routing_crossbar_in > 4'd0)
				prologue_count_reg_routing_crossbar[recv_pkt_from_controller_queue__send__msg[3-:4]][__tmpvar__update_prologue_reg_temp_routing_crossbar_in - 4'd1] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) begin
			__tmpvar__update_prologue_reg_temp_fu_crossbar_in = recv_pkt_from_controller_queue__send__msg[56 + (4'd0 * 2)+:2];
			prologue_count_reg_fu_crossbar[recv_pkt_from_controller_queue__send__msg[3-:4]][sv2v_cast_1(__tmpvar__update_prologue_reg_temp_fu_crossbar_in)] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
		end
	end
	always @(posedge clk) begin : update_raddr_and_fu_prologue
		if (reset) begin
			times <= 11'd0;
			reg_file__raddr[1'd0 * 4+:4] <= 4'd0;
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__ctrl_mem_size_at_update_raddr_and_fu_prologue; i = i + 1'd1)
					prologue_count_reg_fu[sv2v_cast_4(i)] <= 3'd0;
			end
		end
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_CTRL_LOWER_BOUND)))
			reg_file__raddr[1'd0 * 4+:4] <= sv2v_cast_4(recv_pkt_from_controller_queue__send__msg[173-:16]);
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE)))
			times <= 11'd0;
		else begin
			if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU)))
				prologue_count_reg_fu[recv_pkt_from_controller_queue__send__msg[3-:4]] <= sv2v_cast_3(recv_pkt_from_controller_queue__send__msg[173-:16]);
			if (start_iterate_ctrl == 1'd1) begin
				if ((((total_ctrl_steps_val == 11'd0) | (times < total_ctrl_steps_val)) & send_ctrl__rdy) & send_ctrl__val)
					times <= times + 11'd1;
				if (send_ctrl__rdy & send_ctrl__val) begin
					if ({1'b0, reg_file__raddr[1'd0 * 4+:4]} == (ctrl_count_upper_bound - 5'd1))
						reg_file__raddr[1'd0 * 4+:4] <= ctrl_count_lower_bound;
					else
						reg_file__raddr[1'd0 * 4+:4] <= reg_file__raddr[1'd0 * 4+:4] + 4'd1;
					if (prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] > 3'd0)
						prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] <= prologue_count_reg_fu[reg_file__raddr[1'd0 * 4+:4]] - 3'd1;
				end
			end
		end
	end
	function automatic [10:0] sv2v_cast_11;
		input reg [10:0] inp;
		sv2v_cast_11 = inp;
	endfunction
	always @(posedge clk) begin : update_total_ctrl_steps
		if (reset)
			total_ctrl_steps_val <= 11'd4;
		else if (recv_pkt_from_controller_queue__send__val & (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT)))
			total_ctrl_steps_val <= sv2v_cast_11(recv_pkt_from_controller_queue__send__msg[173-:16]);
	end
	always @(posedge clk) begin : update_whether_we_can_iterate_ctrl
		if (reset)
			start_iterate_ctrl <= 1'd0;
		else if (recv_pkt_from_controller_queue__send__val) begin
			if ((recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH)) | (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_RESUME)))
				start_iterate_ctrl <= 1'd1;
			else if (recv_pkt_from_controller_queue__send__msg[179-:6] == sv2v_cast_6(__const__CMD_TERMINATE))
				start_iterate_ctrl <= 1'd0;
		end
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	assign recv_pkt_from_controller_queue__clk = clk;
	assign recv_pkt_from_controller_queue__reset = reset;
	assign recv_from_element_queue__clk = clk;
	assign recv_from_element_queue__reset = reset;
	assign send_ctrl__msg = reg_file__rdata[0+:143];
	assign recv_pkt_from_controller_queue__recv__msg = recv_pkt_from_controller__msg;
	assign recv_pkt_from_controller__rdy = recv_pkt_from_controller_queue__recv__rdy;
	assign recv_pkt_from_controller_queue__recv__val = recv_pkt_from_controller__val;
	assign recv_from_element_queue__recv__msg = recv_from_element__msg;
	assign recv_from_element__rdy = recv_from_element_queue__recv__rdy;
	assign recv_from_element_queue__recv__val = recv_from_element__val;
	initial _sv2v_0 = 0;
endmodule
module MulRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_MUL = 7'd7;
	localparam [6:0] __const__OPT_MUL_CONST = 7'd29;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_MUL) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] * recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_MUL_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] * recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module ShifterRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_LLS = 7'd5;
	localparam [6:0] __const__OPT_LRS = 7'd6;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_LLS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] << recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LRS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] >> recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module LogicRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_OR = 7'd8;
	localparam [6:0] __const__OPT_AND = 7'd10;
	localparam [6:0] __const__OPT_BIT_NOT = 7'd43;
	localparam [6:0] __const__OPT_NOT = 7'd11;
	localparam [6:0] __const__OPT_XOR = 7'd9;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_OR) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] | recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_AND) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] & recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_BIT_NOT) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = ~recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_NOT) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == 16'd0)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = 16'd1;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = 16'd0;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_XOR) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] ^ recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module SelRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_SEL = 7'd27;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [2:0] in2;
	wire [1:0] in2_idx;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		in2 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd2 * 3)+:3] != 3'd0)
				in2 = recv_opt__msg[124 + (2'd2 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_SEL) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == 16'd1)
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in1_idx) * 19+:19];
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in2_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = ((recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & recv_in__msg[((3 - in2_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = (recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1]) & recv_in__val[3 - in2_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in2_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
				recv_in__rdy[3 - in2_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	assign in2_idx = in2[1:0];
	assign vector_factor_power = 3'd0;
	initial _sv2v_0 = 0;
endmodule
module RetRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_RET = 7'd35;
	localparam [3:0] __const__CMD_COMPLETE = 4'd14;
	localparam [6:0] __const__OPT_RET_VOID = 7'd64;
	localparam [4:0] __const__ctrl_mem_size_at_update_already_done = 5'd16;
	reg [0:0] already_done [0:15];
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] j;
			for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(j)) * 19+:19] = 19'h00000;
				end
		end
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_RET) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				if (already_done[ctrl_addr_inport]) begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val;
					recv_opt__rdy = recv_all_val;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2]) begin
					send_to_ctrl_mem__val = recv_all_val & reached_vector_factor;
					send_to_ctrl_mem__msg = {sv2v_cast_6(__const__CMD_COMPLETE), recv_in__msg[(3 - in0_idx) * 19+:19], 8'd0, recv_opt__msg, 4'd0};
					recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
					recv_opt__rdy = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
				end
				else begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val & reached_vector_factor;
					recv_opt__rdy = recv_all_val & reached_vector_factor;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_RET_VOID) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				if (already_done[ctrl_addr_inport]) begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val;
					recv_opt__rdy = recv_all_val;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2]) begin
					send_to_ctrl_mem__val = recv_all_val & reached_vector_factor;
					send_to_ctrl_mem__msg = {sv2v_cast_6(__const__CMD_COMPLETE), 27'h0000000, recv_opt__msg, 4'd0};
					recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
					recv_opt__rdy = (recv_all_val & reached_vector_factor) & send_to_ctrl_mem__rdy;
				end
				else begin
					recv_in__rdy[3 - in0_idx+:1] = recv_all_val & reached_vector_factor;
					recv_opt__rdy = recv_all_val & reached_vector_factor;
				end
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(posedge clk) begin : update_already_done
		if (reset | clear) begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				already_done[sv2v_cast_4(i)] <= 1'd0;
		end
		else if ((((((recv_opt__val & ((recv_opt__msg[142-:7] == __const__OPT_RET) | (recv_opt__msg[142-:7] == __const__OPT_RET_VOID))) & ~already_done[ctrl_addr_inport]) & recv_all_val) & recv_in__msg[((3 - in0_idx) * 19) + 2]) & send_to_ctrl_mem__val) & send_to_ctrl_mem__rdy) begin : sv2v_autoblock_4
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				if (sv2v_cast_4(i) == ctrl_addr_inport)
					already_done[sv2v_cast_4(i)] <= 1'd1;
				else
					already_done[sv2v_cast_4(i)] <= already_done[sv2v_cast_4(i)];
		end
		else begin : sv2v_autoblock_5
			reg [31:0] i;
			for (i = 1'd0; i < __const__ctrl_mem_size_at_update_already_done; i = i + 1'd1)
				already_done[sv2v_cast_4(i)] <= already_done[sv2v_cast_4(i)];
		end
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	initial _sv2v_0 = 0;
endmodule
module PhiRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_PHI = 7'd17;
	localparam [6:0] __const__OPT_PHI_START = 7'd84;
	localparam [6:0] __const__OPT_PHI_CONST = 7'd32;
	reg [0:0] first;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_PHI) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in1_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				end
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PHI_START) begin
				if (first) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else if (recv_in__msg[((3 - in1_idx) * 19) + 2] == 1'd1) begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				end
				else begin
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				end
				recv_all_val = (first & recv_in__val[3 - in0_idx+:1]) | ((~first & recv_in__val[3 - in0_idx+:1]) & recv_in__val[3 - in1_idx+:1]);
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = (~first & recv_all_val) & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PHI_CONST) begin
				if (first)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_const__msg[18-:16];
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				recv_all_val = (first & recv_const__val) | (~first & recv_in__val[3 - in0_idx+:1]);
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				if (first)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_const__msg[2] & reached_vector_factor;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : br_start_once
		if (reset | clear)
			first <= 1'd1;
		if (((recv_opt__msg[142-:7] == __const__OPT_PHI_CONST) | (recv_opt__msg[142-:7] == __const__OPT_PHI_START)) & reached_vector_factor)
			first <= 1'd0;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module AdderRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_ADD = 7'd2;
	localparam [6:0] __const__OPT_ADD_CONST = 7'd25;
	localparam [6:0] __const__OPT_INC = 7'd3;
	localparam [6:0] __const__OPT_SUB = 7'd4;
	localparam [6:0] __const__OPT_SUB_CONST = 7'd36;
	localparam [6:0] __const__OPT_PAS = 7'd31;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_ADD) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_ADD_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				recv_const__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_INC) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] + 16'd1;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_SUB) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] - recv_in__msg[((3 - in1_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_SUB_CONST) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16] - recv_const__msg[18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_PAS) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module MemUnitRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_LD = 7'd12;
	localparam [6:0] __const__OPT_ADD_CONST_LD = 7'd81;
	localparam [6:0] __const__OPT_LD_CONST = 7'd28;
	localparam [6:0] __const__OPT_STR = 7'd13;
	localparam [6:0] __const__OPT_STR_CONST = 7'd58;
	reg [0:0] already_sent_raddr;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	wire [3:0] recv_in_val_vector;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	function automatic [7:0] sv2v_cast_8;
		input reg [7:0] inp;
		sv2v_cast_8 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		to_mem_waddr__val = 1'd0;
		to_mem_waddr__msg = 8'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = 19'h00000;
		to_mem_raddr__val = 1'd0;
		to_mem_raddr__msg = 8'd0;
		from_mem_rdata__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_LD) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & to_mem_raddr__rdy;
				to_mem_raddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)]);
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0))
					to_mem_raddr__val = 1'd0;
				else
					to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0)) begin
					send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				end
				else begin
					send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = from_mem_rdata__msg[2] & reached_vector_factor;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_ADD_CONST_LD) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & to_mem_raddr__rdy;
				recv_const__rdy = 1'd1;
				to_mem_raddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)] + recv_const__msg[3 + 4'd7:3 + 4'd0]);
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0))
					to_mem_raddr__val = 1'd0;
				else
					to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				if (recv_all_val & (recv_in__msg[((3 - in0_idx) * 19) + 2] == 1'd0)) begin
					send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				end
				else begin
					send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = from_mem_rdata__msg[2] & reached_vector_factor;
					recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
				end
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LD_CONST) begin
				recv_all_val = recv_const__val;
				recv_const__rdy = 1'd1;
				to_mem_raddr__msg = sv2v_cast_8(recv_const__msg[3 + 4'd7:3 + 4'd0]);
				to_mem_raddr__val = recv_all_val & ~already_sent_raddr;
				from_mem_rdata__rdy = send_out__rdy[(1 - 1'd0) + 0+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = from_mem_rdata__val;
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = from_mem_rdata__msg;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_const__msg[2] & from_mem_rdata__msg[2]) & reached_vector_factor;
				recv_opt__rdy = send_out__rdy[(1 - 1'd0) + 0+:1] & from_mem_rdata__val;
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_STR) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				recv_in__rdy[3 - in1_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				to_mem_waddr__msg = sv2v_cast_8(recv_in__msg[((3 - in0_idx) * 19) + ((3 + 4'd7) >= (3 + 4'd0) ? 3 + 4'd7 : ((3 + 4'd7) + ((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)) - 1)-:((3 + 4'd7) >= (3 + 4'd0) ? ((3 + 4'd7) - (3 + 4'd0)) + 1 : ((3 + 4'd0) - (3 + 4'd7)) + 1)]);
				to_mem_waddr__val = recv_all_val;
				to_mem_wdata__msg = recv_in__msg[(3 - in1_idx) * 19+:19];
				to_mem_wdata__msg[2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				to_mem_wdata__val = recv_all_val;
				send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
				recv_opt__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_STR_CONST) begin
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				recv_const__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				recv_in__rdy[3 - in0_idx+:1] = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
				to_mem_waddr__msg = sv2v_cast_8(recv_const__msg[3 + 4'd7:3 + 4'd0]);
				to_mem_waddr__val = (recv_all_val & recv_in__msg[((3 - in0_idx) * 19) + 2]) & recv_const__msg[2];
				to_mem_wdata__msg = recv_in__msg[(3 - in0_idx) * 19+:19];
				to_mem_wdata__msg[2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_const__msg[2]) & reached_vector_factor;
				to_mem_wdata__val = (recv_all_val & recv_in__msg[((3 - in0_idx) * 19) + 2]) & recv_const__msg[2];
				send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
				recv_opt__rdy = (recv_all_val & to_mem_waddr__rdy) & to_mem_wdata__rdy;
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : update_already_sent_raddr
		if (reset)
			already_sent_raddr <= 1'd0;
		else if (~recv_opt__val)
			already_sent_raddr <= 1'd0;
		else if (from_mem_rdata__val & from_mem_rdata__rdy)
			already_sent_raddr <= 1'd0;
		else if ((to_mem_raddr__val & to_mem_raddr__rdy) & ~already_sent_raddr)
			already_sent_raddr <= 1'd1;
		else
			already_sent_raddr <= already_sent_raddr;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	assign vector_factor_power = 3'd0;
	initial _sv2v_0 = 0;
endmodule
module GrantRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_comb_logic = 3'd4;
	localparam [1:0] __const__num_outports_at_comb_logic = 2'd2;
	localparam [6:0] __const__OPT_GRT_PRED = 7'd16;
	localparam [6:0] __const__OPT_GRT_ALWAYS = 7'd34;
	localparam [6:0] __const__OPT_GRT_ONCE = 7'd47;
	reg [0:0] already_grt_once;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : comb_logic
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_comb_logic; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_comb_logic; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if (recv_opt__msg[142-:7] == __const__OPT_GRT_PRED) begin
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 18-:16] = recv_in__msg[((3 - in0_idx) * 19) + 18-:16];
				if (recv_in__msg[((3 - in1_idx) * 19) + 18-:16] != 16'd0)
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				else
					send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = 1'd0;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_GRT_ALWAYS) begin
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in0_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_GRT_ONCE) begin
				send_out__msg[((1 - 1'd0) + 0) * 19+:19] = recv_in__msg[(3 - in0_idx) * 19+:19];
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = reached_vector_factor & ~already_grt_once;
				recv_all_val = recv_in__val[3 - in0_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_comb_logic; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : record_grt_once
		if (reset | clear)
			already_grt_once <= 1'd0;
		else if (((~already_grt_once & send_out__val[(1 - 1'd0) + 0+:1]) & send_out__rdy[(1 - 1'd0) + 0+:1]) & (recv_opt__msg[142-:7] == __const__OPT_GRT_ONCE))
			already_grt_once <= 1'd1;
		else
			already_grt_once <= already_grt_once;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__86a84936c5d8479c (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [3:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [75:0] from_mem_rdata__msg;
	output wire [3:0] from_mem_rdata__rdy;
	input wire [3:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [31:0] to_mem_raddr__msg;
	input wire [3:0] to_mem_raddr__rdy;
	output wire [3:0] to_mem_raddr__val;
	output wire [31:0] to_mem_waddr__msg;
	input wire [3:0] to_mem_waddr__rdy;
	output wire [3:0] to_mem_waddr__val;
	output wire [75:0] to_mem_wdata__msg;
	input wire [3:0] to_mem_wdata__rdy;
	output wire [3:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [18:0] conn_src_data_2;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	wire [0:0] conn_src_val_2;
	reg [3:0] fu_recv_const_rdy_vector;
	reg [3:0] fu_recv_in_rdy_vector [0:3];
	reg [3:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:3];
	reg [18:0] inter_fu_data [0:2];
	reg [0:0] inter_fu_valid [0:2];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [3:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:3];
	wire [0:0] fu__clk [0:3];
	reg [3:0] fu__ctrl_addr_inport [0:3];
	wire [0:0] fu__reset [0:3];
	wire [18:0] fu__from_mem_rdata__msg [0:3];
	wire [0:0] fu__from_mem_rdata__rdy [0:3];
	wire [0:0] fu__from_mem_rdata__val [0:3];
	reg [18:0] fu__recv_const__msg [0:3];
	wire [0:0] fu__recv_const__rdy [0:3];
	reg [0:0] fu__recv_const__val [0:3];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:3];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:3];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:3];
	reg [75:0] fu__recv_in__msg [0:3];
	wire [3:0] fu__recv_in__rdy [0:3];
	reg [3:0] fu__recv_in__val [0:3];
	reg [142:0] fu__recv_opt__msg [0:3];
	wire [0:0] fu__recv_opt__rdy [0:3];
	reg [0:0] fu__recv_opt__val [0:3];
	wire [37:0] fu__send_out__msg [0:3];
	reg [1:0] fu__send_out__rdy [0:3];
	wire [1:0] fu__send_out__val [0:3];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:3];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:3];
	wire [0:0] fu__send_to_ctrl_mem__val [0:3];
	wire [7:0] fu__to_mem_raddr__msg [0:3];
	wire [0:0] fu__to_mem_raddr__rdy [0:3];
	wire [0:0] fu__to_mem_raddr__val [0:3];
	wire [7:0] fu__to_mem_waddr__msg [0:3];
	wire [0:0] fu__to_mem_waddr__rdy [0:3];
	wire [0:0] fu__to_mem_waddr__val [0:3];
	wire [18:0] fu__to_mem_wdata__msg [0:3];
	wire [0:0] fu__to_mem_wdata__rdy [0:3];
	wire [0:0] fu__to_mem_wdata__val [0:3];
	PhiRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	AdderRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	MemUnitRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	GrantRTL__60c2e142eb4f83a5 fu__3(
		.clear(fu__clear[3]),
		.clk(fu__clk[3]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[3]),
		.reset(fu__reset[3]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[3]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[3]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[3]),
		.recv_const__msg(fu__recv_const__msg[3]),
		.recv_const__rdy(fu__recv_const__rdy[3]),
		.recv_const__val(fu__recv_const__val[3]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[3]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[3]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[3]),
		.recv_in__msg(fu__recv_in__msg[3]),
		.recv_in__rdy(fu__recv_in__rdy[3]),
		.recv_in__val(fu__recv_in__val[3]),
		.recv_opt__msg(fu__recv_opt__msg[3]),
		.recv_opt__rdy(fu__recv_opt__rdy[3]),
		.recv_opt__val(fu__recv_opt__val[3]),
		.send_out__msg(fu__send_out__msg[3]),
		.send_out__rdy(fu__send_out__rdy[3]),
		.send_out__val(fu__send_out__val[3]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[3]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[3]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[3]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[3]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[3]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[3]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[3]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[3]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[3]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[3]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[3]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[3])
	);
	reg [0:0] __tmpvar__fsm_seq_t0_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t0_is_last;
	reg [0:0] __tmpvar__comb_logic_t0_is_single;
	always @(*) begin : comb_logic_t0
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd3] = recv_opt__msg;
		fu__recv_opt__val[2'd3] = 1'd0;
		fu__recv_const__msg[2'd3] = recv_const__msg;
		fu__recv_const__val[2'd3] = recv_const__val;
		fu_recv_const_rdy_vector[2'd3] = fu__recv_const__rdy[2'd3];
		fu_recv_opt_rdy_vector[2'd3] = 1'd0;
		fu_stage_rdy[2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd3] = 1'd0;
		fu__recv_in__msg[2'd3][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd3][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd3] = 1'd0;
		fu__send_out__rdy[2'd3][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd3][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t0_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t0_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd90)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd95)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd96)
				__tmpvar__comb_logic_t0_is_single = 1'd0;
			if (__tmpvar__comb_logic_t0_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd3] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd3] = fu__recv_opt__rdy[2'd3];
				fu_recv_in_rdy_vector[2'd0][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd3][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd90) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd2;
					fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd12;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd2];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd2];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd95) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd84;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd2;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd2) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd12;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd2];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd2];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd96) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd84;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd3] = 1'd1;
					fu__recv_opt__msg[2'd3] = recv_opt__msg;
					fu__recv_opt__msg[2'd3][142-:7] = 7'd16;
					fu__recv_in__msg[2'd3][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[2'd1];
					fu__recv_in__val[2'd3][(3 - 2'd0) + 0+:1] = inter_fu_valid[2'd1];
					fu_recv_in_rdy_vector[2'd1][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd3] = fu__recv_in__rdy[2'd3][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd3] = fu__recv_opt__rdy[2'd3];
					all_stage_fus_done = fu_stage_rdy[2'd3];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd3][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd3][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd3];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t0
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		fu__recv_from_ctrl_mem__msg[2'd3] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd3] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd3] = fu__recv_from_ctrl_mem__rdy[2'd3];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd3]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd3];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd3];
		end
		fu__send_to_ctrl_mem__rdy[2'd3] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd3] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t0
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t0
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[2'd0] <= 19'h00000;
			inter_fu_valid[2'd0] <= 1'd0;
			inter_fu_data[2'd1] <= 19'h00000;
			inter_fu_valid[2'd1] <= 1'd0;
			inter_fu_data[2'd2] <= 19'h00000;
			inter_fu_valid[2'd2] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t0_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd90)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd95)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd96)
					__tmpvar__fsm_seq_t0_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t0_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[2'd0] <= 1'd0;
					inter_fu_valid[2'd1] <= 1'd0;
					inter_fu_valid[2'd2] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[2'd0] <= conn_src_data_0;
				inter_fu_valid[2'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[2'd1] <= conn_src_data_1;
				inter_fu_valid[2'd1] <= 1'd1;
			end
			if (conn_src_val_2) begin
				inter_fu_data[2'd2] <= conn_src_data_2;
				inter_fu_valid[2'd2] <= 1'd1;
			end
			__tmpvar__fsm_seq_t0_is_last = 1'd0;
			if (pattern_reg == 7'd90) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (pattern_reg == 7'd95) begin
				if (stage_reg == 2'd2)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (pattern_reg == 7'd96) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t0_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t0_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[2'd0] <= 1'd0;
				inter_fu_valid[2'd1] <= 1'd0;
				inter_fu_valid[2'd2] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign fu__clk[3] = clk;
	assign fu__reset[3] = reset;
	assign to_mem_raddr__msg[24+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[3+:1];
	assign to_mem_raddr__val[3+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[57+:19];
	assign from_mem_rdata__rdy[3+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[3+:1];
	assign to_mem_waddr__msg[24+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[3+:1];
	assign to_mem_waddr__val[3+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[57+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[3+:1];
	assign to_mem_wdata__val[3+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[3+:1];
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[3];
	assign fu__to_mem_raddr__rdy[3] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[3];
	assign fu__from_mem_rdata__msg[3] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[3];
	assign fu__from_mem_rdata__val[3] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[3];
	assign fu__to_mem_waddr__rdy[3] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[3];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[3];
	assign fu__to_mem_wdata__rdy[3] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[3];
	assign fu__clear[3] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_1 = fu__send_out__val[0][1+:1];
	assign conn_src_data_2 = fu__send_out__msg[1][19+:19];
	assign conn_src_val_2 = fu__send_out__val[1][1+:1];
	initial _sv2v_0 = 0;
endmodule
module CompRTL__60c2e142eb4f83a5 (
	clear,
	clk,
	ctrl_addr_inport,
	reset,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [0:0] reset;
	input wire [18:0] from_mem_rdata__msg;
	output reg [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output reg [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output reg [0:0] to_mem_raddr__val;
	output reg [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output reg [0:0] to_mem_waddr__val;
	output reg [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output reg [0:0] to_mem_wdata__val;
	localparam [18:0] const_one = 19'h00008;
	localparam [18:0] const_zero = 19'h00000;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [0:0] __const__latency_at_proceed_latency = 1'd1;
	localparam [2:0] __const__num_inports_at_read_reg = 3'd4;
	localparam [1:0] __const__num_outports_at_read_reg = 2'd2;
	localparam [6:0] __const__OPT_EQ = 7'd14;
	localparam [6:0] __const__OPT_NE = 7'd45;
	localparam [6:0] __const__OPT_EQ_CONST = 7'd33;
	localparam [6:0] __const__OPT_NE_CONST = 7'd46;
	localparam [6:0] __const__OPT_LT = 7'd60;
	reg [2:0] in0;
	wire [1:0] in0_idx;
	reg [2:0] in1;
	wire [1:0] in1_idx;
	reg [0:0] latency;
	reg [0:0] reached_vector_factor;
	reg [0:0] recv_all_val;
	reg [7:0] vector_factor_counter;
	wire [2:0] vector_factor_power;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : read_reg
		if (_sv2v_0)
			;
		recv_all_val = 1'd0;
		in0 = 3'd0;
		in1 = 3'd0;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_read_reg; i = i + 1'd1)
				recv_in__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_read_reg; i = i + 1'd1)
				begin
					send_out__val[1 - sv2v_cast_1(i)+:1] = 1'd0;
					send_out__msg[(1 - sv2v_cast_1(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		send_to_ctrl_mem__val = 1'd0;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		recv_from_ctrl_mem__rdy = 1'd0;
		if (recv_opt__val) begin
			if (recv_opt__msg[124 + (2'd0 * 3)+:3] != 3'd0)
				in0 = recv_opt__msg[124 + (2'd0 * 3)+:3] - 3'd1;
			if (recv_opt__msg[124 + (2'd1 * 3)+:3] != 3'd0)
				in1 = recv_opt__msg[124 + (2'd1 * 3)+:3] - 3'd1;
		end
		if (recv_opt__val) begin
			if ((recv_opt__msg[142-:7] == __const__OPT_EQ) | (recv_opt__msg[142-:7] == __const__OPT_NE)) begin
				if ((recv_opt__msg[142-:7] == __const__OPT_EQ) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == recv_in__msg[((3 - in1_idx) * 19) + 18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else if ((recv_opt__msg[142-:7] == __const__OPT_NE) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] != recv_in__msg[((3 - in1_idx) * 19) + 18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if ((recv_opt__msg[142-:7] == __const__OPT_EQ_CONST) | (recv_opt__msg[142-:7] == __const__OPT_NE_CONST)) begin
				if ((recv_opt__msg[142-:7] == __const__OPT_EQ_CONST) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] == recv_const__msg[18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else if ((recv_opt__msg[142-:7] == __const__OPT_NE_CONST) & (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] != recv_const__msg[18-:16]))
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = recv_in__msg[((3 - in0_idx) * 19) + 2] & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_const__val;
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_const__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else if (recv_opt__msg[142-:7] == __const__OPT_LT) begin
				if (recv_in__msg[((3 - in0_idx) * 19) + 18-:16] < recv_in__msg[((3 - in1_idx) * 19) + 18-:16])
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_one;
				else
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = const_zero;
				send_out__msg[(((1 - 1'd0) + 0) * 19) + 2] = (recv_in__msg[((3 - in0_idx) * 19) + 2] & recv_in__msg[((3 - in1_idx) * 19) + 2]) & reached_vector_factor;
				recv_all_val = recv_in__val[3 - in0_idx+:1] & recv_in__val[3 - in1_idx+:1];
				send_out__val[(1 - 1'd0) + 0+:1] = recv_all_val;
				recv_in__rdy[3 - in0_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_in__rdy[3 - in1_idx+:1] = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
				recv_opt__rdy = recv_all_val & send_out__rdy[(1 - 1'd0) + 0+:1];
			end
			else begin
				begin : sv2v_autoblock_3
					reg [31:0] j;
					for (j = 1'd0; j < __const__num_outports_at_read_reg; j = j + 1'd1)
						send_out__val[1 - sv2v_cast_1(j)+:1] = 1'd0;
				end
				recv_opt__rdy = 1'd0;
				recv_in__rdy[3 - in0_idx+:1] = 1'd0;
				recv_in__rdy[3 - in1_idx+:1] = 1'd0;
			end
		end
	end
	always @(*) begin : update_mem
		if (_sv2v_0)
			;
		to_mem_waddr__val = 1'd0;
		to_mem_wdata__val = 1'd0;
		to_mem_wdata__msg = const_zero;
		to_mem_waddr__msg = 8'd0;
		to_mem_raddr__msg = 8'd0;
		to_mem_raddr__val = 1'd0;
		from_mem_rdata__rdy = 1'd0;
	end
	always @(*) begin : update_reached_vector_factor
		if (_sv2v_0)
			;
		reached_vector_factor = 1'd0;
		if (recv_opt__val & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) >= (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
			reached_vector_factor = 1'd1;
	end
	always @(posedge clk) begin : proceed_latency
		if (recv_opt__msg[142-:7] == __const__OPT_START)
			latency <= 1'd0;
		else if (latency == (__const__latency_at_proceed_latency - 1'd1))
			latency <= 1'd0;
		else
			latency <= latency + 1'd1;
	end
	always @(posedge clk) begin : update_vector_factor_counter
		if (reset)
			vector_factor_counter <= 8'd0;
		else if (recv_opt__val) begin
			if (recv_opt__msg[48] & ((vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power})) < (8'd1 << {{5 {1'b0}}, recv_opt__msg[51-:3]})))
				vector_factor_counter <= vector_factor_counter + (8'd1 << {{5 {1'b0}}, vector_factor_power});
			else if (recv_opt__msg[48] & reached_vector_factor)
				vector_factor_counter <= 8'd0;
		end
	end
	assign vector_factor_power = 3'd0;
	assign in0_idx = in0[1:0];
	assign in1_idx = in1[1:0];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__4e9cc4545b7dc699 (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [2:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [56:0] from_mem_rdata__msg;
	output wire [2:0] from_mem_rdata__rdy;
	input wire [2:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [23:0] to_mem_raddr__msg;
	input wire [2:0] to_mem_raddr__rdy;
	output wire [2:0] to_mem_raddr__val;
	output wire [23:0] to_mem_waddr__msg;
	input wire [2:0] to_mem_waddr__rdy;
	output wire [2:0] to_mem_waddr__val;
	output wire [56:0] to_mem_wdata__msg;
	input wire [2:0] to_mem_wdata__rdy;
	output wire [2:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	reg [2:0] fu_recv_const_rdy_vector;
	reg [2:0] fu_recv_in_rdy_vector [0:3];
	reg [2:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:2];
	reg [18:0] inter_fu_data [0:1];
	reg [0:0] inter_fu_valid [0:1];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [2:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:2];
	wire [0:0] fu__clk [0:2];
	reg [3:0] fu__ctrl_addr_inport [0:2];
	wire [0:0] fu__reset [0:2];
	wire [18:0] fu__from_mem_rdata__msg [0:2];
	wire [0:0] fu__from_mem_rdata__rdy [0:2];
	wire [0:0] fu__from_mem_rdata__val [0:2];
	reg [18:0] fu__recv_const__msg [0:2];
	wire [0:0] fu__recv_const__rdy [0:2];
	reg [0:0] fu__recv_const__val [0:2];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:2];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:2];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:2];
	reg [75:0] fu__recv_in__msg [0:2];
	wire [3:0] fu__recv_in__rdy [0:2];
	reg [3:0] fu__recv_in__val [0:2];
	reg [142:0] fu__recv_opt__msg [0:2];
	wire [0:0] fu__recv_opt__rdy [0:2];
	reg [0:0] fu__recv_opt__val [0:2];
	wire [37:0] fu__send_out__msg [0:2];
	reg [1:0] fu__send_out__rdy [0:2];
	wire [1:0] fu__send_out__val [0:2];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:2];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:2];
	wire [0:0] fu__send_to_ctrl_mem__val [0:2];
	wire [7:0] fu__to_mem_raddr__msg [0:2];
	wire [0:0] fu__to_mem_raddr__rdy [0:2];
	wire [0:0] fu__to_mem_raddr__val [0:2];
	wire [7:0] fu__to_mem_waddr__msg [0:2];
	wire [0:0] fu__to_mem_waddr__rdy [0:2];
	wire [0:0] fu__to_mem_waddr__val [0:2];
	wire [18:0] fu__to_mem_wdata__msg [0:2];
	wire [0:0] fu__to_mem_wdata__rdy [0:2];
	wire [0:0] fu__to_mem_wdata__val [0:2];
	CompRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	GrantRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	GrantRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	reg [0:0] __tmpvar__fsm_seq_t1_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t1_is_last;
	reg [0:0] __tmpvar__comb_logic_t1_is_single;
	always @(*) begin : comb_logic_t1
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t1_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t1_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd91)
				__tmpvar__comb_logic_t1_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd92)
				__tmpvar__comb_logic_t1_is_single = 1'd0;
			if (__tmpvar__comb_logic_t1_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd91) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd14;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd16;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd16;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd1];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd1];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd1] & fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1] & fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd92) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd14;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd16;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t1
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t1
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t1
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[1'd0] <= 19'h00000;
			inter_fu_valid[1'd0] <= 1'd0;
			inter_fu_data[1'd1] <= 19'h00000;
			inter_fu_valid[1'd1] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t1_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd91)
					__tmpvar__fsm_seq_t1_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd92)
					__tmpvar__fsm_seq_t1_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t1_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[1'd0] <= 1'd0;
					inter_fu_valid[1'd1] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[1'd0] <= conn_src_data_0;
				inter_fu_valid[1'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[1'd1] <= conn_src_data_1;
				inter_fu_valid[1'd1] <= 1'd1;
			end
			__tmpvar__fsm_seq_t1_is_last = 1'd0;
			if (pattern_reg == 7'd91) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t1_is_last = 1'd1;
			end
			if (pattern_reg == 7'd92) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t1_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t1_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[1'd0] <= 1'd0;
				inter_fu_valid[1'd1] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_1 = fu__send_out__val[0][1+:1];
	initial _sv2v_0 = 0;
endmodule
module TemplateRTL__76255f6ba1796d6a (
	clear,
	clk,
	ctrl_addr_inport,
	is_composite_out,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [2:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	output wire [0:0] is_composite_out;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [56:0] from_mem_rdata__msg;
	output wire [2:0] from_mem_rdata__rdy;
	input wire [2:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [23:0] to_mem_raddr__msg;
	input wire [2:0] to_mem_raddr__rdy;
	output wire [2:0] to_mem_raddr__val;
	output wire [23:0] to_mem_waddr__msg;
	input wire [2:0] to_mem_waddr__rdy;
	output wire [2:0] to_mem_waddr__val;
	output wire [56:0] to_mem_wdata__msg;
	input wire [2:0] to_mem_wdata__rdy;
	output wire [2:0] to_mem_wdata__val;
	reg [0:0] all_stage_fus_done;
	wire [18:0] conn_src_data_0;
	wire [18:0] conn_src_data_1;
	wire [0:0] conn_src_val_0;
	wire [0:0] conn_src_val_1;
	reg [2:0] fu_recv_const_rdy_vector;
	reg [2:0] fu_recv_in_rdy_vector [0:3];
	reg [2:0] fu_recv_opt_rdy_vector;
	reg [0:0] fu_stage_rdy [0:2];
	reg [18:0] inter_fu_data [0:1];
	reg [0:0] inter_fu_valid [0:1];
	reg [0:0] is_composite;
	reg [6:0] pattern_reg;
	reg [2:0] recv_from_controller_rdy_vector;
	reg [1:0] stage_reg;
	wire [0:0] fu__clear [0:2];
	wire [0:0] fu__clk [0:2];
	reg [3:0] fu__ctrl_addr_inport [0:2];
	wire [0:0] fu__reset [0:2];
	wire [18:0] fu__from_mem_rdata__msg [0:2];
	wire [0:0] fu__from_mem_rdata__rdy [0:2];
	wire [0:0] fu__from_mem_rdata__val [0:2];
	reg [18:0] fu__recv_const__msg [0:2];
	wire [0:0] fu__recv_const__rdy [0:2];
	reg [0:0] fu__recv_const__val [0:2];
	reg [179:0] fu__recv_from_ctrl_mem__msg [0:2];
	wire [0:0] fu__recv_from_ctrl_mem__rdy [0:2];
	reg [0:0] fu__recv_from_ctrl_mem__val [0:2];
	reg [75:0] fu__recv_in__msg [0:2];
	wire [3:0] fu__recv_in__rdy [0:2];
	reg [3:0] fu__recv_in__val [0:2];
	reg [142:0] fu__recv_opt__msg [0:2];
	wire [0:0] fu__recv_opt__rdy [0:2];
	reg [0:0] fu__recv_opt__val [0:2];
	wire [37:0] fu__send_out__msg [0:2];
	reg [1:0] fu__send_out__rdy [0:2];
	wire [1:0] fu__send_out__val [0:2];
	wire [179:0] fu__send_to_ctrl_mem__msg [0:2];
	reg [0:0] fu__send_to_ctrl_mem__rdy [0:2];
	wire [0:0] fu__send_to_ctrl_mem__val [0:2];
	wire [7:0] fu__to_mem_raddr__msg [0:2];
	wire [0:0] fu__to_mem_raddr__rdy [0:2];
	wire [0:0] fu__to_mem_raddr__val [0:2];
	wire [7:0] fu__to_mem_waddr__msg [0:2];
	wire [0:0] fu__to_mem_waddr__rdy [0:2];
	wire [0:0] fu__to_mem_waddr__val [0:2];
	wire [18:0] fu__to_mem_wdata__msg [0:2];
	wire [0:0] fu__to_mem_wdata__rdy [0:2];
	wire [0:0] fu__to_mem_wdata__val [0:2];
	GrantRTL__60c2e142eb4f83a5 fu__0(
		.clear(fu__clear[0]),
		.clk(fu__clk[0]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[0]),
		.reset(fu__reset[0]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[0]),
		.recv_const__msg(fu__recv_const__msg[0]),
		.recv_const__rdy(fu__recv_const__rdy[0]),
		.recv_const__val(fu__recv_const__val[0]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[0]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[0]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[0]),
		.recv_in__msg(fu__recv_in__msg[0]),
		.recv_in__rdy(fu__recv_in__rdy[0]),
		.recv_in__val(fu__recv_in__val[0]),
		.recv_opt__msg(fu__recv_opt__msg[0]),
		.recv_opt__rdy(fu__recv_opt__rdy[0]),
		.recv_opt__val(fu__recv_opt__val[0]),
		.send_out__msg(fu__send_out__msg[0]),
		.send_out__rdy(fu__send_out__rdy[0]),
		.send_out__val(fu__send_out__val[0]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[0]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[0]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[0]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[0])
	);
	PhiRTL__60c2e142eb4f83a5 fu__1(
		.clear(fu__clear[1]),
		.clk(fu__clk[1]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[1]),
		.reset(fu__reset[1]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[1]),
		.recv_const__msg(fu__recv_const__msg[1]),
		.recv_const__rdy(fu__recv_const__rdy[1]),
		.recv_const__val(fu__recv_const__val[1]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[1]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[1]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[1]),
		.recv_in__msg(fu__recv_in__msg[1]),
		.recv_in__rdy(fu__recv_in__rdy[1]),
		.recv_in__val(fu__recv_in__val[1]),
		.recv_opt__msg(fu__recv_opt__msg[1]),
		.recv_opt__rdy(fu__recv_opt__rdy[1]),
		.recv_opt__val(fu__recv_opt__val[1]),
		.send_out__msg(fu__send_out__msg[1]),
		.send_out__rdy(fu__send_out__rdy[1]),
		.send_out__val(fu__send_out__val[1]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[1]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[1]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[1]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[1])
	);
	PhiRTL__60c2e142eb4f83a5 fu__2(
		.clear(fu__clear[2]),
		.clk(fu__clk[2]),
		.ctrl_addr_inport(fu__ctrl_addr_inport[2]),
		.reset(fu__reset[2]),
		.from_mem_rdata__msg(fu__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(fu__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(fu__from_mem_rdata__val[2]),
		.recv_const__msg(fu__recv_const__msg[2]),
		.recv_const__rdy(fu__recv_const__rdy[2]),
		.recv_const__val(fu__recv_const__val[2]),
		.recv_from_ctrl_mem__msg(fu__recv_from_ctrl_mem__msg[2]),
		.recv_from_ctrl_mem__rdy(fu__recv_from_ctrl_mem__rdy[2]),
		.recv_from_ctrl_mem__val(fu__recv_from_ctrl_mem__val[2]),
		.recv_in__msg(fu__recv_in__msg[2]),
		.recv_in__rdy(fu__recv_in__rdy[2]),
		.recv_in__val(fu__recv_in__val[2]),
		.recv_opt__msg(fu__recv_opt__msg[2]),
		.recv_opt__rdy(fu__recv_opt__rdy[2]),
		.recv_opt__val(fu__recv_opt__val[2]),
		.send_out__msg(fu__send_out__msg[2]),
		.send_out__rdy(fu__send_out__rdy[2]),
		.send_out__val(fu__send_out__val[2]),
		.send_to_ctrl_mem__msg(fu__send_to_ctrl_mem__msg[2]),
		.send_to_ctrl_mem__rdy(fu__send_to_ctrl_mem__rdy[2]),
		.send_to_ctrl_mem__val(fu__send_to_ctrl_mem__val[2]),
		.to_mem_raddr__msg(fu__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(fu__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(fu__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(fu__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(fu__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(fu__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(fu__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(fu__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(fu__to_mem_wdata__val[2])
	);
	reg [0:0] __tmpvar__fsm_seq_t2_is_comp;
	reg [0:0] __tmpvar__fsm_seq_t2_is_last;
	reg [0:0] __tmpvar__comb_logic_t2_is_single;
	always @(*) begin : comb_logic_t2
		if (_sv2v_0)
			;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		fu__recv_opt__msg[2'd0] = recv_opt__msg;
		fu__recv_opt__val[2'd0] = 1'd0;
		fu__recv_const__msg[2'd0] = recv_const__msg;
		fu__recv_const__val[2'd0] = recv_const__val;
		fu_recv_const_rdy_vector[2'd0] = fu__recv_const__rdy[2'd0];
		fu_recv_opt_rdy_vector[2'd0] = 1'd0;
		fu_stage_rdy[2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd0] = 1'd0;
		fu__recv_in__msg[2'd0][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd0][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd0] = 1'd0;
		fu__send_out__rdy[2'd0][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd0][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd1] = recv_opt__msg;
		fu__recv_opt__val[2'd1] = 1'd0;
		fu__recv_const__msg[2'd1] = recv_const__msg;
		fu__recv_const__val[2'd1] = recv_const__val;
		fu_recv_const_rdy_vector[2'd1] = fu__recv_const__rdy[2'd1];
		fu_recv_opt_rdy_vector[2'd1] = 1'd0;
		fu_stage_rdy[2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd1] = 1'd0;
		fu__recv_in__msg[2'd1][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd1][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd1] = 1'd0;
		fu__send_out__rdy[2'd1][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd1][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		fu__recv_opt__msg[2'd2] = recv_opt__msg;
		fu__recv_opt__val[2'd2] = 1'd0;
		fu__recv_const__msg[2'd2] = recv_const__msg;
		fu__recv_const__val[2'd2] = recv_const__val;
		fu_recv_const_rdy_vector[2'd2] = fu__recv_const__rdy[2'd2];
		fu_recv_opt_rdy_vector[2'd2] = 1'd0;
		fu_stage_rdy[2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
		fu_recv_in_rdy_vector[2'd0][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
		fu_recv_in_rdy_vector[2'd1][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
		fu_recv_in_rdy_vector[2'd2][2'd2] = 1'd0;
		fu__recv_in__msg[2'd2][((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		fu__recv_in__val[2'd2][(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
		fu_recv_in_rdy_vector[2'd3][2'd2] = 1'd0;
		fu__send_out__rdy[2'd2][(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		fu__send_out__rdy[2'd2][(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		recv_in__rdy[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in__rdy[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_const__rdy = 1'd0;
		recv_opt__rdy = 1'd0;
		all_stage_fus_done = 1'd0;
		__tmpvar__comb_logic_t2_is_single = 1'd0;
		if ((~is_composite & recv_opt__val) & (prologue_count_inport == 3'd0)) begin
			__tmpvar__comb_logic_t2_is_single = 1'd1;
			if (recv_opt__msg[142-:7] == 7'd93)
				__tmpvar__comb_logic_t2_is_single = 1'd0;
			if (recv_opt__msg[142-:7] == 7'd94)
				__tmpvar__comb_logic_t2_is_single = 1'd0;
			if (__tmpvar__comb_logic_t2_is_single) begin
				fu__recv_opt__val[2'd0] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd0] = fu__recv_opt__rdy[2'd0];
				fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd1] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd1] = fu__recv_opt__rdy[2'd1];
				fu_recv_in_rdy_vector[2'd0][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
				fu__recv_opt__val[2'd2] = recv_opt__val;
				fu_recv_opt_rdy_vector[2'd2] = fu__recv_opt__rdy[2'd2];
				fu_recv_in_rdy_vector[2'd0][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd0) + 0+:1];
				fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
				fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
				fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
				recv_opt__rdy = |fu_recv_opt_rdy_vector;
				if (fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd0][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd0][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd1) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1]) begin
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
				end
				if (fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1]) begin
					send_out__msg[((1 - 1'd1) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd1) + 0) * 19+:19];
					send_out__val[(1 - 1'd1) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd1) + 0+:1];
				end
			end
		end
		else if (is_composite) begin
			if (pattern_reg == 7'd93) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd47;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd84;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
				end
				if (stage_reg == 2'd2) begin
					fu__recv_opt__val[2'd2] = 1'd1;
					fu__recv_opt__msg[2'd2] = recv_opt__msg;
					fu__recv_opt__msg[2'd2][142-:7] = 7'd84;
					fu__recv_in__msg[2'd2][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd1];
					fu__recv_in__val[2'd2][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd1];
					fu_recv_in_rdy_vector[2'd1][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd2] = fu__recv_in__rdy[2'd2][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd2] = fu__recv_opt__rdy[2'd2];
					all_stage_fus_done = fu_stage_rdy[2'd2];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd2][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd2][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd2];
				end
			end
			if (pattern_reg == 7'd94) begin
				if (stage_reg == 2'd0) begin
					fu__recv_opt__val[2'd0] = 1'd1;
					fu__recv_opt__msg[2'd0] = recv_opt__msg;
					fu__recv_opt__msg[2'd0][142-:7] = 7'd47;
					fu_recv_in_rdy_vector[2'd0][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd0) + 0+:1];
					fu_recv_in_rdy_vector[2'd1][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd0] = fu__recv_in__rdy[2'd0][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd0] = fu__recv_opt__rdy[2'd0];
					all_stage_fus_done = fu_stage_rdy[2'd0];
				end
				if (stage_reg == 2'd1) begin
					fu__recv_opt__val[2'd1] = 1'd1;
					fu__recv_opt__msg[2'd1] = recv_opt__msg;
					fu__recv_opt__msg[2'd1][142-:7] = 7'd84;
					fu__recv_in__msg[2'd1][((3 - 2'd0) + 0) * 19+:19] = inter_fu_data[1'd0];
					fu__recv_in__val[2'd1][(3 - 2'd0) + 0+:1] = inter_fu_valid[1'd0];
					fu_recv_in_rdy_vector[2'd1][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd1) + 0+:1];
					fu_recv_in_rdy_vector[2'd2][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd2) + 0+:1];
					fu_recv_in_rdy_vector[2'd3][2'd1] = fu__recv_in__rdy[2'd1][(3 - 2'd3) + 0+:1];
					fu_stage_rdy[2'd1] = fu__recv_opt__rdy[2'd1];
					all_stage_fus_done = fu_stage_rdy[2'd1];
					send_out__msg[((1 - 1'd0) + 0) * 19+:19] = fu__send_out__msg[2'd1][((1 - 1'd0) + 0) * 19+:19];
					send_out__val[(1 - 1'd0) + 0+:1] = fu__send_out__val[2'd1][(1 - 1'd0) + 0+:1];
					recv_opt__rdy = fu_stage_rdy[2'd1];
				end
			end
		end
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |fu_recv_in_rdy_vector[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |fu_recv_in_rdy_vector[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |fu_recv_in_rdy_vector[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |fu_recv_in_rdy_vector[2'd3];
		recv_const__rdy = |fu_recv_const_rdy_vector;
		if (prologue_count_inport != 3'd0)
			recv_opt__rdy = 1'd1;
	end
	always @(*) begin : connect_to_controller_t2
		if (_sv2v_0)
			;
		fu__recv_from_ctrl_mem__msg[2'd0] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd0] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd0] = fu__recv_from_ctrl_mem__rdy[2'd0];
		fu__recv_from_ctrl_mem__msg[2'd1] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd1] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd1] = fu__recv_from_ctrl_mem__rdy[2'd1];
		fu__recv_from_ctrl_mem__msg[2'd2] = recv_from_ctrl_mem__msg;
		fu__recv_from_ctrl_mem__val[2'd2] = recv_from_ctrl_mem__val;
		recv_from_controller_rdy_vector[2'd2] = fu__recv_from_ctrl_mem__rdy[2'd2];
		recv_from_ctrl_mem__rdy = |recv_from_controller_rdy_vector;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (fu__send_to_ctrl_mem__val[2'd0]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd0];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd0];
		end
		fu__send_to_ctrl_mem__rdy[2'd0] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd0] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd1]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd1];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd1];
		end
		fu__send_to_ctrl_mem__rdy[2'd1] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd1] = ctrl_addr_inport;
		if (fu__send_to_ctrl_mem__val[2'd2]) begin
			send_to_ctrl_mem__msg = fu__send_to_ctrl_mem__msg[2'd2];
			send_to_ctrl_mem__val = fu__send_to_ctrl_mem__val[2'd2];
		end
		fu__send_to_ctrl_mem__rdy[2'd2] = send_to_ctrl_mem__rdy;
		fu__ctrl_addr_inport[2'd2] = ctrl_addr_inport;
	end
	always @(*) begin : ground_streaming_t2
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(posedge clk) begin : fsm_seq_t2
		if (reset) begin
			stage_reg <= 2'd0;
			pattern_reg <= 7'd0;
			is_composite <= 1'd0;
			inter_fu_data[1'd0] <= 19'h00000;
			inter_fu_valid[1'd0] <= 1'd0;
			inter_fu_data[1'd1] <= 19'h00000;
			inter_fu_valid[1'd1] <= 1'd0;
		end
		else if (~is_composite) begin
			if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
				__tmpvar__fsm_seq_t2_is_comp = 1'd0;
				if (recv_opt__msg[142-:7] == 7'd93)
					__tmpvar__fsm_seq_t2_is_comp = 1'd1;
				if (recv_opt__msg[142-:7] == 7'd94)
					__tmpvar__fsm_seq_t2_is_comp = 1'd1;
				if (__tmpvar__fsm_seq_t2_is_comp) begin
					is_composite <= 1'd1;
					pattern_reg <= recv_opt__msg[142-:7];
					stage_reg <= 2'd0;
					inter_fu_valid[1'd0] <= 1'd0;
					inter_fu_valid[1'd1] <= 1'd0;
				end
			end
		end
		else if (all_stage_fus_done) begin
			if (conn_src_val_0) begin
				inter_fu_data[1'd0] <= conn_src_data_0;
				inter_fu_valid[1'd0] <= 1'd1;
			end
			if (conn_src_val_1) begin
				inter_fu_data[1'd1] <= conn_src_data_1;
				inter_fu_valid[1'd1] <= 1'd1;
			end
			__tmpvar__fsm_seq_t2_is_last = 1'd0;
			if (pattern_reg == 7'd93) begin
				if (stage_reg == 2'd2)
					__tmpvar__fsm_seq_t2_is_last = 1'd1;
			end
			if (pattern_reg == 7'd94) begin
				if (stage_reg == 2'd1)
					__tmpvar__fsm_seq_t2_is_last = 1'd1;
			end
			if (__tmpvar__fsm_seq_t2_is_last) begin
				is_composite <= 1'd0;
				stage_reg <= 2'd0;
				inter_fu_valid[1'd0] <= 1'd0;
				inter_fu_valid[1'd1] <= 1'd0;
			end
			else
				stage_reg <= stage_reg + 2'd1;
		end
	end
	assign fu__clk[0] = clk;
	assign fu__reset[0] = reset;
	assign fu__clk[1] = clk;
	assign fu__reset[1] = reset;
	assign fu__clk[2] = clk;
	assign fu__reset[2] = reset;
	assign to_mem_raddr__msg[16+:8] = fu__to_mem_raddr__msg[0];
	assign fu__to_mem_raddr__rdy[0] = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = fu__to_mem_raddr__val[0];
	assign fu__from_mem_rdata__msg[0] = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = fu__from_mem_rdata__rdy[0];
	assign fu__from_mem_rdata__val[0] = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = fu__to_mem_waddr__msg[0];
	assign fu__to_mem_waddr__rdy[0] = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = fu__to_mem_waddr__val[0];
	assign to_mem_wdata__msg[38+:19] = fu__to_mem_wdata__msg[0];
	assign fu__to_mem_wdata__rdy[0] = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = fu__to_mem_wdata__val[0];
	assign fu__clear[0] = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = fu__to_mem_raddr__msg[1];
	assign fu__to_mem_raddr__rdy[1] = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = fu__to_mem_raddr__val[1];
	assign fu__from_mem_rdata__msg[1] = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = fu__from_mem_rdata__rdy[1];
	assign fu__from_mem_rdata__val[1] = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = fu__to_mem_waddr__msg[1];
	assign fu__to_mem_waddr__rdy[1] = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = fu__to_mem_waddr__val[1];
	assign to_mem_wdata__msg[19+:19] = fu__to_mem_wdata__msg[1];
	assign fu__to_mem_wdata__rdy[1] = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = fu__to_mem_wdata__val[1];
	assign fu__clear[1] = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = fu__to_mem_raddr__msg[2];
	assign fu__to_mem_raddr__rdy[2] = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = fu__to_mem_raddr__val[2];
	assign fu__from_mem_rdata__msg[2] = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = fu__from_mem_rdata__rdy[2];
	assign fu__from_mem_rdata__val[2] = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = fu__to_mem_waddr__msg[2];
	assign fu__to_mem_waddr__rdy[2] = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = fu__to_mem_waddr__val[2];
	assign to_mem_wdata__msg[0+:19] = fu__to_mem_wdata__msg[2];
	assign fu__to_mem_wdata__rdy[2] = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = fu__to_mem_wdata__val[2];
	assign fu__clear[2] = clear[0+:1];
	assign is_composite_out = is_composite;
	assign conn_src_data_0 = fu__send_out__msg[0][19+:19];
	assign conn_src_val_0 = fu__send_out__val[0][1+:1];
	assign conn_src_data_1 = fu__send_out__msg[1][19+:19];
	assign conn_src_val_1 = fu__send_out__val[1][1+:1];
	initial _sv2v_0 = 0;
endmodule
module MultiTemplateRTL__e2562c566908f837 (
	clear,
	clk,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_const__msg,
	recv_const__rdy,
	recv_const__val,
	recv_from_ctrl_mem__msg,
	recv_from_ctrl_mem__rdy,
	recv_from_ctrl_mem__val,
	recv_in__msg,
	recv_in__rdy,
	recv_in__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	recv_pkt_from_controller__msg,
	recv_pkt_from_controller__rdy,
	recv_pkt_from_controller__val,
	send_out__msg,
	send_out__rdy,
	send_out__val,
	send_to_ctrl_mem__msg,
	send_to_ctrl_mem__rdy,
	send_to_ctrl_mem__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [14:0] clear;
	input wire [0:0] clk;
	input wire [3:0] ctrl_addr_inport;
	input wire [2:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [284:0] from_mem_rdata__msg;
	output wire [14:0] from_mem_rdata__rdy;
	input wire [14:0] from_mem_rdata__val;
	input wire [18:0] recv_const__msg;
	output reg [0:0] recv_const__rdy;
	input wire [0:0] recv_const__val;
	input wire [179:0] recv_from_ctrl_mem__msg;
	output reg [0:0] recv_from_ctrl_mem__rdy;
	input wire [0:0] recv_from_ctrl_mem__val;
	input wire [75:0] recv_in__msg;
	output reg [3:0] recv_in__rdy;
	input wire [3:0] recv_in__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	input wire [204:0] recv_pkt_from_controller__msg;
	output reg [0:0] recv_pkt_from_controller__rdy;
	input wire [0:0] recv_pkt_from_controller__val;
	output reg [37:0] send_out__msg;
	input wire [1:0] send_out__rdy;
	output reg [1:0] send_out__val;
	output reg [179:0] send_to_ctrl_mem__msg;
	input wire [0:0] send_to_ctrl_mem__rdy;
	output reg [0:0] send_to_ctrl_mem__val;
	output wire [119:0] to_mem_raddr__msg;
	input wire [14:0] to_mem_raddr__rdy;
	output wire [14:0] to_mem_raddr__val;
	output wire [119:0] to_mem_waddr__msg;
	input wire [14:0] to_mem_waddr__rdy;
	output wire [14:0] to_mem_waddr__val;
	output wire [284:0] to_mem_wdata__msg;
	input wire [14:0] to_mem_wdata__rdy;
	output wire [14:0] to_mem_wdata__val;
	reg [7:0] recv_const_rdy_vec;
	reg [7:0] recv_from_ctrl_rdy_vec;
	reg [7:0] recv_in_rdy_vec [0:3];
	reg [7:0] recv_opt_rdy_vec;
	wire [0:0] basicfu_a__clear;
	wire [0:0] basicfu_a__clk;
	wire [3:0] basicfu_a__ctrl_addr_inport;
	wire [0:0] basicfu_a__reset;
	wire [18:0] basicfu_a__from_mem_rdata__msg;
	wire [0:0] basicfu_a__from_mem_rdata__rdy;
	wire [0:0] basicfu_a__from_mem_rdata__val;
	reg [18:0] basicfu_a__recv_const__msg;
	wire [0:0] basicfu_a__recv_const__rdy;
	reg [0:0] basicfu_a__recv_const__val;
	reg [179:0] basicfu_a__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_a__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_a__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_a__recv_in__msg;
	wire [3:0] basicfu_a__recv_in__rdy;
	reg [3:0] basicfu_a__recv_in__val;
	reg [142:0] basicfu_a__recv_opt__msg;
	wire [0:0] basicfu_a__recv_opt__rdy;
	reg [0:0] basicfu_a__recv_opt__val;
	wire [37:0] basicfu_a__send_out__msg;
	reg [1:0] basicfu_a__send_out__rdy;
	wire [1:0] basicfu_a__send_out__val;
	wire [179:0] basicfu_a__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_a__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_a__send_to_ctrl_mem__val;
	wire [7:0] basicfu_a__to_mem_raddr__msg;
	wire [0:0] basicfu_a__to_mem_raddr__rdy;
	wire [0:0] basicfu_a__to_mem_raddr__val;
	wire [7:0] basicfu_a__to_mem_waddr__msg;
	wire [0:0] basicfu_a__to_mem_waddr__rdy;
	wire [0:0] basicfu_a__to_mem_waddr__val;
	wire [18:0] basicfu_a__to_mem_wdata__msg;
	wire [0:0] basicfu_a__to_mem_wdata__rdy;
	wire [0:0] basicfu_a__to_mem_wdata__val;
	MulRTL__60c2e142eb4f83a5 basicfu_a(
		.clear(basicfu_a__clear),
		.clk(basicfu_a__clk),
		.ctrl_addr_inport(basicfu_a__ctrl_addr_inport),
		.reset(basicfu_a__reset),
		.from_mem_rdata__msg(basicfu_a__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_a__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_a__from_mem_rdata__val),
		.recv_const__msg(basicfu_a__recv_const__msg),
		.recv_const__rdy(basicfu_a__recv_const__rdy),
		.recv_const__val(basicfu_a__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_a__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_a__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_a__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_a__recv_in__msg),
		.recv_in__rdy(basicfu_a__recv_in__rdy),
		.recv_in__val(basicfu_a__recv_in__val),
		.recv_opt__msg(basicfu_a__recv_opt__msg),
		.recv_opt__rdy(basicfu_a__recv_opt__rdy),
		.recv_opt__val(basicfu_a__recv_opt__val),
		.send_out__msg(basicfu_a__send_out__msg),
		.send_out__rdy(basicfu_a__send_out__rdy),
		.send_out__val(basicfu_a__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_a__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_a__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_a__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_a__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_a__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_a__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_a__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_a__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_a__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_a__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_a__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_a__to_mem_wdata__val)
	);
	wire [0:0] basicfu_b__clear;
	wire [0:0] basicfu_b__clk;
	wire [3:0] basicfu_b__ctrl_addr_inport;
	wire [0:0] basicfu_b__reset;
	wire [18:0] basicfu_b__from_mem_rdata__msg;
	wire [0:0] basicfu_b__from_mem_rdata__rdy;
	wire [0:0] basicfu_b__from_mem_rdata__val;
	reg [18:0] basicfu_b__recv_const__msg;
	wire [0:0] basicfu_b__recv_const__rdy;
	reg [0:0] basicfu_b__recv_const__val;
	reg [179:0] basicfu_b__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_b__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_b__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_b__recv_in__msg;
	wire [3:0] basicfu_b__recv_in__rdy;
	reg [3:0] basicfu_b__recv_in__val;
	reg [142:0] basicfu_b__recv_opt__msg;
	wire [0:0] basicfu_b__recv_opt__rdy;
	reg [0:0] basicfu_b__recv_opt__val;
	wire [37:0] basicfu_b__send_out__msg;
	reg [1:0] basicfu_b__send_out__rdy;
	wire [1:0] basicfu_b__send_out__val;
	wire [179:0] basicfu_b__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_b__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_b__send_to_ctrl_mem__val;
	wire [7:0] basicfu_b__to_mem_raddr__msg;
	wire [0:0] basicfu_b__to_mem_raddr__rdy;
	wire [0:0] basicfu_b__to_mem_raddr__val;
	wire [7:0] basicfu_b__to_mem_waddr__msg;
	wire [0:0] basicfu_b__to_mem_waddr__rdy;
	wire [0:0] basicfu_b__to_mem_waddr__val;
	wire [18:0] basicfu_b__to_mem_wdata__msg;
	wire [0:0] basicfu_b__to_mem_wdata__rdy;
	wire [0:0] basicfu_b__to_mem_wdata__val;
	ShifterRTL__60c2e142eb4f83a5 basicfu_b(
		.clear(basicfu_b__clear),
		.clk(basicfu_b__clk),
		.ctrl_addr_inport(basicfu_b__ctrl_addr_inport),
		.reset(basicfu_b__reset),
		.from_mem_rdata__msg(basicfu_b__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_b__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_b__from_mem_rdata__val),
		.recv_const__msg(basicfu_b__recv_const__msg),
		.recv_const__rdy(basicfu_b__recv_const__rdy),
		.recv_const__val(basicfu_b__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_b__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_b__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_b__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_b__recv_in__msg),
		.recv_in__rdy(basicfu_b__recv_in__rdy),
		.recv_in__val(basicfu_b__recv_in__val),
		.recv_opt__msg(basicfu_b__recv_opt__msg),
		.recv_opt__rdy(basicfu_b__recv_opt__rdy),
		.recv_opt__val(basicfu_b__recv_opt__val),
		.send_out__msg(basicfu_b__send_out__msg),
		.send_out__rdy(basicfu_b__send_out__rdy),
		.send_out__val(basicfu_b__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_b__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_b__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_b__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_b__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_b__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_b__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_b__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_b__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_b__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_b__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_b__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_b__to_mem_wdata__val)
	);
	wire [0:0] basicfu_c__clear;
	wire [0:0] basicfu_c__clk;
	wire [3:0] basicfu_c__ctrl_addr_inport;
	wire [0:0] basicfu_c__reset;
	wire [18:0] basicfu_c__from_mem_rdata__msg;
	wire [0:0] basicfu_c__from_mem_rdata__rdy;
	wire [0:0] basicfu_c__from_mem_rdata__val;
	reg [18:0] basicfu_c__recv_const__msg;
	wire [0:0] basicfu_c__recv_const__rdy;
	reg [0:0] basicfu_c__recv_const__val;
	reg [179:0] basicfu_c__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_c__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_c__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_c__recv_in__msg;
	wire [3:0] basicfu_c__recv_in__rdy;
	reg [3:0] basicfu_c__recv_in__val;
	reg [142:0] basicfu_c__recv_opt__msg;
	wire [0:0] basicfu_c__recv_opt__rdy;
	reg [0:0] basicfu_c__recv_opt__val;
	wire [37:0] basicfu_c__send_out__msg;
	reg [1:0] basicfu_c__send_out__rdy;
	wire [1:0] basicfu_c__send_out__val;
	wire [179:0] basicfu_c__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_c__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_c__send_to_ctrl_mem__val;
	wire [7:0] basicfu_c__to_mem_raddr__msg;
	wire [0:0] basicfu_c__to_mem_raddr__rdy;
	wire [0:0] basicfu_c__to_mem_raddr__val;
	wire [7:0] basicfu_c__to_mem_waddr__msg;
	wire [0:0] basicfu_c__to_mem_waddr__rdy;
	wire [0:0] basicfu_c__to_mem_waddr__val;
	wire [18:0] basicfu_c__to_mem_wdata__msg;
	wire [0:0] basicfu_c__to_mem_wdata__rdy;
	wire [0:0] basicfu_c__to_mem_wdata__val;
	LogicRTL__60c2e142eb4f83a5 basicfu_c(
		.clear(basicfu_c__clear),
		.clk(basicfu_c__clk),
		.ctrl_addr_inport(basicfu_c__ctrl_addr_inport),
		.reset(basicfu_c__reset),
		.from_mem_rdata__msg(basicfu_c__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_c__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_c__from_mem_rdata__val),
		.recv_const__msg(basicfu_c__recv_const__msg),
		.recv_const__rdy(basicfu_c__recv_const__rdy),
		.recv_const__val(basicfu_c__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_c__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_c__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_c__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_c__recv_in__msg),
		.recv_in__rdy(basicfu_c__recv_in__rdy),
		.recv_in__val(basicfu_c__recv_in__val),
		.recv_opt__msg(basicfu_c__recv_opt__msg),
		.recv_opt__rdy(basicfu_c__recv_opt__rdy),
		.recv_opt__val(basicfu_c__recv_opt__val),
		.send_out__msg(basicfu_c__send_out__msg),
		.send_out__rdy(basicfu_c__send_out__rdy),
		.send_out__val(basicfu_c__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_c__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_c__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_c__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_c__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_c__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_c__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_c__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_c__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_c__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_c__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_c__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_c__to_mem_wdata__val)
	);
	wire [0:0] basicfu_d__clear;
	wire [0:0] basicfu_d__clk;
	wire [3:0] basicfu_d__ctrl_addr_inport;
	wire [0:0] basicfu_d__reset;
	wire [18:0] basicfu_d__from_mem_rdata__msg;
	wire [0:0] basicfu_d__from_mem_rdata__rdy;
	wire [0:0] basicfu_d__from_mem_rdata__val;
	reg [18:0] basicfu_d__recv_const__msg;
	wire [0:0] basicfu_d__recv_const__rdy;
	reg [0:0] basicfu_d__recv_const__val;
	reg [179:0] basicfu_d__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_d__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_d__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_d__recv_in__msg;
	wire [3:0] basicfu_d__recv_in__rdy;
	reg [3:0] basicfu_d__recv_in__val;
	reg [142:0] basicfu_d__recv_opt__msg;
	wire [0:0] basicfu_d__recv_opt__rdy;
	reg [0:0] basicfu_d__recv_opt__val;
	wire [37:0] basicfu_d__send_out__msg;
	reg [1:0] basicfu_d__send_out__rdy;
	wire [1:0] basicfu_d__send_out__val;
	wire [179:0] basicfu_d__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_d__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_d__send_to_ctrl_mem__val;
	wire [7:0] basicfu_d__to_mem_raddr__msg;
	wire [0:0] basicfu_d__to_mem_raddr__rdy;
	wire [0:0] basicfu_d__to_mem_raddr__val;
	wire [7:0] basicfu_d__to_mem_waddr__msg;
	wire [0:0] basicfu_d__to_mem_waddr__rdy;
	wire [0:0] basicfu_d__to_mem_waddr__val;
	wire [18:0] basicfu_d__to_mem_wdata__msg;
	wire [0:0] basicfu_d__to_mem_wdata__rdy;
	wire [0:0] basicfu_d__to_mem_wdata__val;
	SelRTL__60c2e142eb4f83a5 basicfu_d(
		.clear(basicfu_d__clear),
		.clk(basicfu_d__clk),
		.ctrl_addr_inport(basicfu_d__ctrl_addr_inport),
		.reset(basicfu_d__reset),
		.from_mem_rdata__msg(basicfu_d__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_d__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_d__from_mem_rdata__val),
		.recv_const__msg(basicfu_d__recv_const__msg),
		.recv_const__rdy(basicfu_d__recv_const__rdy),
		.recv_const__val(basicfu_d__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_d__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_d__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_d__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_d__recv_in__msg),
		.recv_in__rdy(basicfu_d__recv_in__rdy),
		.recv_in__val(basicfu_d__recv_in__val),
		.recv_opt__msg(basicfu_d__recv_opt__msg),
		.recv_opt__rdy(basicfu_d__recv_opt__rdy),
		.recv_opt__val(basicfu_d__recv_opt__val),
		.send_out__msg(basicfu_d__send_out__msg),
		.send_out__rdy(basicfu_d__send_out__rdy),
		.send_out__val(basicfu_d__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_d__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_d__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_d__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_d__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_d__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_d__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_d__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_d__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_d__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_d__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_d__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_d__to_mem_wdata__val)
	);
	wire [0:0] basicfu_e__clear;
	wire [0:0] basicfu_e__clk;
	wire [3:0] basicfu_e__ctrl_addr_inport;
	wire [0:0] basicfu_e__reset;
	wire [18:0] basicfu_e__from_mem_rdata__msg;
	wire [0:0] basicfu_e__from_mem_rdata__rdy;
	wire [0:0] basicfu_e__from_mem_rdata__val;
	reg [18:0] basicfu_e__recv_const__msg;
	wire [0:0] basicfu_e__recv_const__rdy;
	reg [0:0] basicfu_e__recv_const__val;
	reg [179:0] basicfu_e__recv_from_ctrl_mem__msg;
	wire [0:0] basicfu_e__recv_from_ctrl_mem__rdy;
	reg [0:0] basicfu_e__recv_from_ctrl_mem__val;
	reg [75:0] basicfu_e__recv_in__msg;
	wire [3:0] basicfu_e__recv_in__rdy;
	reg [3:0] basicfu_e__recv_in__val;
	reg [142:0] basicfu_e__recv_opt__msg;
	wire [0:0] basicfu_e__recv_opt__rdy;
	reg [0:0] basicfu_e__recv_opt__val;
	wire [37:0] basicfu_e__send_out__msg;
	reg [1:0] basicfu_e__send_out__rdy;
	wire [1:0] basicfu_e__send_out__val;
	wire [179:0] basicfu_e__send_to_ctrl_mem__msg;
	reg [0:0] basicfu_e__send_to_ctrl_mem__rdy;
	wire [0:0] basicfu_e__send_to_ctrl_mem__val;
	wire [7:0] basicfu_e__to_mem_raddr__msg;
	wire [0:0] basicfu_e__to_mem_raddr__rdy;
	wire [0:0] basicfu_e__to_mem_raddr__val;
	wire [7:0] basicfu_e__to_mem_waddr__msg;
	wire [0:0] basicfu_e__to_mem_waddr__rdy;
	wire [0:0] basicfu_e__to_mem_waddr__val;
	wire [18:0] basicfu_e__to_mem_wdata__msg;
	wire [0:0] basicfu_e__to_mem_wdata__rdy;
	wire [0:0] basicfu_e__to_mem_wdata__val;
	RetRTL__60c2e142eb4f83a5 basicfu_e(
		.clear(basicfu_e__clear),
		.clk(basicfu_e__clk),
		.ctrl_addr_inport(basicfu_e__ctrl_addr_inport),
		.reset(basicfu_e__reset),
		.from_mem_rdata__msg(basicfu_e__from_mem_rdata__msg),
		.from_mem_rdata__rdy(basicfu_e__from_mem_rdata__rdy),
		.from_mem_rdata__val(basicfu_e__from_mem_rdata__val),
		.recv_const__msg(basicfu_e__recv_const__msg),
		.recv_const__rdy(basicfu_e__recv_const__rdy),
		.recv_const__val(basicfu_e__recv_const__val),
		.recv_from_ctrl_mem__msg(basicfu_e__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(basicfu_e__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(basicfu_e__recv_from_ctrl_mem__val),
		.recv_in__msg(basicfu_e__recv_in__msg),
		.recv_in__rdy(basicfu_e__recv_in__rdy),
		.recv_in__val(basicfu_e__recv_in__val),
		.recv_opt__msg(basicfu_e__recv_opt__msg),
		.recv_opt__rdy(basicfu_e__recv_opt__rdy),
		.recv_opt__val(basicfu_e__recv_opt__val),
		.send_out__msg(basicfu_e__send_out__msg),
		.send_out__rdy(basicfu_e__send_out__rdy),
		.send_out__val(basicfu_e__send_out__val),
		.send_to_ctrl_mem__msg(basicfu_e__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(basicfu_e__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(basicfu_e__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(basicfu_e__to_mem_raddr__msg),
		.to_mem_raddr__rdy(basicfu_e__to_mem_raddr__rdy),
		.to_mem_raddr__val(basicfu_e__to_mem_raddr__val),
		.to_mem_waddr__msg(basicfu_e__to_mem_waddr__msg),
		.to_mem_waddr__rdy(basicfu_e__to_mem_waddr__rdy),
		.to_mem_waddr__val(basicfu_e__to_mem_waddr__val),
		.to_mem_wdata__msg(basicfu_e__to_mem_wdata__msg),
		.to_mem_wdata__rdy(basicfu_e__to_mem_wdata__rdy),
		.to_mem_wdata__val(basicfu_e__to_mem_wdata__val)
	);
	wire [3:0] template_a__clear;
	wire [0:0] template_a__clk;
	wire [3:0] template_a__ctrl_addr_inport;
	wire [0:0] template_a__is_composite_out;
	wire [2:0] template_a__prologue_count_inport;
	wire [0:0] template_a__reset;
	wire [4:0] template_a__tile_id;
	wire [75:0] template_a__from_mem_rdata__msg;
	wire [3:0] template_a__from_mem_rdata__rdy;
	wire [3:0] template_a__from_mem_rdata__val;
	reg [18:0] template_a__recv_const__msg;
	wire [0:0] template_a__recv_const__rdy;
	reg [0:0] template_a__recv_const__val;
	reg [179:0] template_a__recv_from_ctrl_mem__msg;
	wire [0:0] template_a__recv_from_ctrl_mem__rdy;
	reg [0:0] template_a__recv_from_ctrl_mem__val;
	reg [75:0] template_a__recv_in__msg;
	wire [3:0] template_a__recv_in__rdy;
	reg [3:0] template_a__recv_in__val;
	reg [142:0] template_a__recv_opt__msg;
	wire [0:0] template_a__recv_opt__rdy;
	reg [0:0] template_a__recv_opt__val;
	wire [204:0] template_a__recv_pkt_from_controller__msg;
	wire [0:0] template_a__recv_pkt_from_controller__rdy;
	wire [0:0] template_a__recv_pkt_from_controller__val;
	wire [37:0] template_a__send_out__msg;
	reg [1:0] template_a__send_out__rdy;
	wire [1:0] template_a__send_out__val;
	wire [179:0] template_a__send_to_ctrl_mem__msg;
	reg [0:0] template_a__send_to_ctrl_mem__rdy;
	wire [0:0] template_a__send_to_ctrl_mem__val;
	wire [31:0] template_a__to_mem_raddr__msg;
	wire [3:0] template_a__to_mem_raddr__rdy;
	wire [3:0] template_a__to_mem_raddr__val;
	wire [31:0] template_a__to_mem_waddr__msg;
	wire [3:0] template_a__to_mem_waddr__rdy;
	wire [3:0] template_a__to_mem_waddr__val;
	wire [75:0] template_a__to_mem_wdata__msg;
	wire [3:0] template_a__to_mem_wdata__rdy;
	wire [3:0] template_a__to_mem_wdata__val;
	TemplateRTL__86a84936c5d8479c template_a(
		.clear(template_a__clear),
		.clk(template_a__clk),
		.ctrl_addr_inport(template_a__ctrl_addr_inport),
		.is_composite_out(template_a__is_composite_out),
		.prologue_count_inport(template_a__prologue_count_inport),
		.reset(template_a__reset),
		.tile_id(template_a__tile_id),
		.from_mem_rdata__msg(template_a__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_a__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_a__from_mem_rdata__val),
		.recv_const__msg(template_a__recv_const__msg),
		.recv_const__rdy(template_a__recv_const__rdy),
		.recv_const__val(template_a__recv_const__val),
		.recv_from_ctrl_mem__msg(template_a__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_a__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_a__recv_from_ctrl_mem__val),
		.recv_in__msg(template_a__recv_in__msg),
		.recv_in__rdy(template_a__recv_in__rdy),
		.recv_in__val(template_a__recv_in__val),
		.recv_opt__msg(template_a__recv_opt__msg),
		.recv_opt__rdy(template_a__recv_opt__rdy),
		.recv_opt__val(template_a__recv_opt__val),
		.recv_pkt_from_controller__msg(template_a__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_a__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_a__recv_pkt_from_controller__val),
		.send_out__msg(template_a__send_out__msg),
		.send_out__rdy(template_a__send_out__rdy),
		.send_out__val(template_a__send_out__val),
		.send_to_ctrl_mem__msg(template_a__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_a__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_a__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_a__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_a__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_a__to_mem_raddr__val),
		.to_mem_waddr__msg(template_a__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_a__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_a__to_mem_waddr__val),
		.to_mem_wdata__msg(template_a__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_a__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_a__to_mem_wdata__val)
	);
	wire [2:0] template_b__clear;
	wire [0:0] template_b__clk;
	wire [3:0] template_b__ctrl_addr_inport;
	wire [0:0] template_b__is_composite_out;
	wire [2:0] template_b__prologue_count_inport;
	wire [0:0] template_b__reset;
	wire [4:0] template_b__tile_id;
	wire [56:0] template_b__from_mem_rdata__msg;
	wire [2:0] template_b__from_mem_rdata__rdy;
	wire [2:0] template_b__from_mem_rdata__val;
	reg [18:0] template_b__recv_const__msg;
	wire [0:0] template_b__recv_const__rdy;
	reg [0:0] template_b__recv_const__val;
	reg [179:0] template_b__recv_from_ctrl_mem__msg;
	wire [0:0] template_b__recv_from_ctrl_mem__rdy;
	reg [0:0] template_b__recv_from_ctrl_mem__val;
	reg [75:0] template_b__recv_in__msg;
	wire [3:0] template_b__recv_in__rdy;
	reg [3:0] template_b__recv_in__val;
	reg [142:0] template_b__recv_opt__msg;
	wire [0:0] template_b__recv_opt__rdy;
	reg [0:0] template_b__recv_opt__val;
	wire [204:0] template_b__recv_pkt_from_controller__msg;
	wire [0:0] template_b__recv_pkt_from_controller__rdy;
	wire [0:0] template_b__recv_pkt_from_controller__val;
	wire [37:0] template_b__send_out__msg;
	reg [1:0] template_b__send_out__rdy;
	wire [1:0] template_b__send_out__val;
	wire [179:0] template_b__send_to_ctrl_mem__msg;
	reg [0:0] template_b__send_to_ctrl_mem__rdy;
	wire [0:0] template_b__send_to_ctrl_mem__val;
	wire [23:0] template_b__to_mem_raddr__msg;
	wire [2:0] template_b__to_mem_raddr__rdy;
	wire [2:0] template_b__to_mem_raddr__val;
	wire [23:0] template_b__to_mem_waddr__msg;
	wire [2:0] template_b__to_mem_waddr__rdy;
	wire [2:0] template_b__to_mem_waddr__val;
	wire [56:0] template_b__to_mem_wdata__msg;
	wire [2:0] template_b__to_mem_wdata__rdy;
	wire [2:0] template_b__to_mem_wdata__val;
	TemplateRTL__4e9cc4545b7dc699 template_b(
		.clear(template_b__clear),
		.clk(template_b__clk),
		.ctrl_addr_inport(template_b__ctrl_addr_inport),
		.is_composite_out(template_b__is_composite_out),
		.prologue_count_inport(template_b__prologue_count_inport),
		.reset(template_b__reset),
		.tile_id(template_b__tile_id),
		.from_mem_rdata__msg(template_b__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_b__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_b__from_mem_rdata__val),
		.recv_const__msg(template_b__recv_const__msg),
		.recv_const__rdy(template_b__recv_const__rdy),
		.recv_const__val(template_b__recv_const__val),
		.recv_from_ctrl_mem__msg(template_b__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_b__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_b__recv_from_ctrl_mem__val),
		.recv_in__msg(template_b__recv_in__msg),
		.recv_in__rdy(template_b__recv_in__rdy),
		.recv_in__val(template_b__recv_in__val),
		.recv_opt__msg(template_b__recv_opt__msg),
		.recv_opt__rdy(template_b__recv_opt__rdy),
		.recv_opt__val(template_b__recv_opt__val),
		.recv_pkt_from_controller__msg(template_b__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_b__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_b__recv_pkt_from_controller__val),
		.send_out__msg(template_b__send_out__msg),
		.send_out__rdy(template_b__send_out__rdy),
		.send_out__val(template_b__send_out__val),
		.send_to_ctrl_mem__msg(template_b__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_b__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_b__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_b__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_b__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_b__to_mem_raddr__val),
		.to_mem_waddr__msg(template_b__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_b__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_b__to_mem_waddr__val),
		.to_mem_wdata__msg(template_b__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_b__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_b__to_mem_wdata__val)
	);
	wire [2:0] template_c__clear;
	wire [0:0] template_c__clk;
	wire [3:0] template_c__ctrl_addr_inport;
	wire [0:0] template_c__is_composite_out;
	wire [2:0] template_c__prologue_count_inport;
	wire [0:0] template_c__reset;
	wire [4:0] template_c__tile_id;
	wire [56:0] template_c__from_mem_rdata__msg;
	wire [2:0] template_c__from_mem_rdata__rdy;
	wire [2:0] template_c__from_mem_rdata__val;
	reg [18:0] template_c__recv_const__msg;
	wire [0:0] template_c__recv_const__rdy;
	reg [0:0] template_c__recv_const__val;
	reg [179:0] template_c__recv_from_ctrl_mem__msg;
	wire [0:0] template_c__recv_from_ctrl_mem__rdy;
	reg [0:0] template_c__recv_from_ctrl_mem__val;
	reg [75:0] template_c__recv_in__msg;
	wire [3:0] template_c__recv_in__rdy;
	reg [3:0] template_c__recv_in__val;
	reg [142:0] template_c__recv_opt__msg;
	wire [0:0] template_c__recv_opt__rdy;
	reg [0:0] template_c__recv_opt__val;
	wire [204:0] template_c__recv_pkt_from_controller__msg;
	wire [0:0] template_c__recv_pkt_from_controller__rdy;
	wire [0:0] template_c__recv_pkt_from_controller__val;
	wire [37:0] template_c__send_out__msg;
	reg [1:0] template_c__send_out__rdy;
	wire [1:0] template_c__send_out__val;
	wire [179:0] template_c__send_to_ctrl_mem__msg;
	reg [0:0] template_c__send_to_ctrl_mem__rdy;
	wire [0:0] template_c__send_to_ctrl_mem__val;
	wire [23:0] template_c__to_mem_raddr__msg;
	wire [2:0] template_c__to_mem_raddr__rdy;
	wire [2:0] template_c__to_mem_raddr__val;
	wire [23:0] template_c__to_mem_waddr__msg;
	wire [2:0] template_c__to_mem_waddr__rdy;
	wire [2:0] template_c__to_mem_waddr__val;
	wire [56:0] template_c__to_mem_wdata__msg;
	wire [2:0] template_c__to_mem_wdata__rdy;
	wire [2:0] template_c__to_mem_wdata__val;
	TemplateRTL__76255f6ba1796d6a template_c(
		.clear(template_c__clear),
		.clk(template_c__clk),
		.ctrl_addr_inport(template_c__ctrl_addr_inport),
		.is_composite_out(template_c__is_composite_out),
		.prologue_count_inport(template_c__prologue_count_inport),
		.reset(template_c__reset),
		.tile_id(template_c__tile_id),
		.from_mem_rdata__msg(template_c__from_mem_rdata__msg),
		.from_mem_rdata__rdy(template_c__from_mem_rdata__rdy),
		.from_mem_rdata__val(template_c__from_mem_rdata__val),
		.recv_const__msg(template_c__recv_const__msg),
		.recv_const__rdy(template_c__recv_const__rdy),
		.recv_const__val(template_c__recv_const__val),
		.recv_from_ctrl_mem__msg(template_c__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(template_c__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(template_c__recv_from_ctrl_mem__val),
		.recv_in__msg(template_c__recv_in__msg),
		.recv_in__rdy(template_c__recv_in__rdy),
		.recv_in__val(template_c__recv_in__val),
		.recv_opt__msg(template_c__recv_opt__msg),
		.recv_opt__rdy(template_c__recv_opt__rdy),
		.recv_opt__val(template_c__recv_opt__val),
		.recv_pkt_from_controller__msg(template_c__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(template_c__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(template_c__recv_pkt_from_controller__val),
		.send_out__msg(template_c__send_out__msg),
		.send_out__rdy(template_c__send_out__rdy),
		.send_out__val(template_c__send_out__val),
		.send_to_ctrl_mem__msg(template_c__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(template_c__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(template_c__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(template_c__to_mem_raddr__msg),
		.to_mem_raddr__rdy(template_c__to_mem_raddr__rdy),
		.to_mem_raddr__val(template_c__to_mem_raddr__val),
		.to_mem_waddr__msg(template_c__to_mem_waddr__msg),
		.to_mem_waddr__rdy(template_c__to_mem_waddr__rdy),
		.to_mem_waddr__val(template_c__to_mem_waddr__val),
		.to_mem_wdata__msg(template_c__to_mem_wdata__msg),
		.to_mem_wdata__rdy(template_c__to_mem_wdata__rdy),
		.to_mem_wdata__val(template_c__to_mem_wdata__val)
	);
	reg [0:0] __tmpvar__route_and_aggregate_any_composite;
	always @(*) begin : connect_to_controller
		if (_sv2v_0)
			;
		template_a__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_a__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd0] = template_a__recv_from_ctrl_mem__rdy;
		template_b__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_b__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd1] = template_b__recv_from_ctrl_mem__rdy;
		template_c__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		template_c__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd2] = template_c__recv_from_ctrl_mem__rdy;
		basicfu_a__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_a__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd3] = basicfu_a__recv_from_ctrl_mem__rdy;
		basicfu_b__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_b__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd4] = basicfu_b__recv_from_ctrl_mem__rdy;
		basicfu_c__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_c__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd5] = basicfu_c__recv_from_ctrl_mem__rdy;
		basicfu_d__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_d__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd6] = basicfu_d__recv_from_ctrl_mem__rdy;
		basicfu_e__recv_from_ctrl_mem__msg = recv_from_ctrl_mem__msg;
		basicfu_e__recv_from_ctrl_mem__val = recv_from_ctrl_mem__val;
		recv_from_ctrl_rdy_vec[3'd7] = basicfu_e__recv_from_ctrl_mem__rdy;
		recv_from_ctrl_mem__rdy = |recv_from_ctrl_rdy_vec;
		send_to_ctrl_mem__msg = 180'h000000000000000000000000000000000000000000000;
		send_to_ctrl_mem__val = 1'd0;
		if (template_a__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_a__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_a__send_to_ctrl_mem__val;
		end
		template_a__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (template_b__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_b__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_b__send_to_ctrl_mem__val;
		end
		template_b__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (template_c__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = template_c__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = template_c__send_to_ctrl_mem__val;
		end
		template_c__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_a__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_a__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_a__send_to_ctrl_mem__val;
		end
		basicfu_a__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_b__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_b__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_b__send_to_ctrl_mem__val;
		end
		basicfu_b__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_c__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_c__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_c__send_to_ctrl_mem__val;
		end
		basicfu_c__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_d__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_d__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_d__send_to_ctrl_mem__val;
		end
		basicfu_d__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
		if (basicfu_e__send_to_ctrl_mem__val) begin
			send_to_ctrl_mem__msg = basicfu_e__send_to_ctrl_mem__msg;
			send_to_ctrl_mem__val = basicfu_e__send_to_ctrl_mem__val;
		end
		basicfu_e__send_to_ctrl_mem__rdy = send_to_ctrl_mem__rdy;
	end
	always @(*) begin : ground_streaming
		if (_sv2v_0)
			;
		recv_pkt_from_controller__rdy = 1'd0;
	end
	always @(*) begin : route_and_aggregate
		if (_sv2v_0)
			;
		template_a__recv_opt__val = 1'd0;
		template_a__recv_opt__msg = recv_opt__msg;
		template_a__recv_const__val = 1'd0;
		template_a__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd0] = 1'd0;
		recv_const_rdy_vec[3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd0] = 1'd0;
		template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_a__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd0] = 1'd0;
		template_b__recv_opt__val = 1'd0;
		template_b__recv_opt__msg = recv_opt__msg;
		template_b__recv_const__val = 1'd0;
		template_b__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd1] = 1'd0;
		recv_const_rdy_vec[3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd1] = 1'd0;
		template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_b__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd1] = 1'd0;
		template_c__recv_opt__val = 1'd0;
		template_c__recv_opt__msg = recv_opt__msg;
		template_c__recv_const__val = 1'd0;
		template_c__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd2] = 1'd0;
		recv_const_rdy_vec[3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd2] = 1'd0;
		template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		template_c__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd2] = 1'd0;
		basicfu_a__recv_opt__val = 1'd0;
		basicfu_a__recv_opt__msg = recv_opt__msg;
		basicfu_a__recv_const__val = 1'd0;
		basicfu_a__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd3] = 1'd0;
		recv_const_rdy_vec[3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd3] = 1'd0;
		basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd3] = 1'd0;
		basicfu_b__recv_opt__val = 1'd0;
		basicfu_b__recv_opt__msg = recv_opt__msg;
		basicfu_b__recv_const__val = 1'd0;
		basicfu_b__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd4] = 1'd0;
		recv_const_rdy_vec[3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd4] = 1'd0;
		basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd4] = 1'd0;
		basicfu_c__recv_opt__val = 1'd0;
		basicfu_c__recv_opt__msg = recv_opt__msg;
		basicfu_c__recv_const__val = 1'd0;
		basicfu_c__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd5] = 1'd0;
		recv_const_rdy_vec[3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd5] = 1'd0;
		basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd5] = 1'd0;
		basicfu_d__recv_opt__val = 1'd0;
		basicfu_d__recv_opt__msg = recv_opt__msg;
		basicfu_d__recv_const__val = 1'd0;
		basicfu_d__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd6] = 1'd0;
		recv_const_rdy_vec[3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd6] = 1'd0;
		basicfu_d__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_d__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd6] = 1'd0;
		basicfu_e__recv_opt__val = 1'd0;
		basicfu_e__recv_opt__msg = recv_opt__msg;
		basicfu_e__recv_const__val = 1'd0;
		basicfu_e__recv_const__msg = recv_const__msg;
		recv_opt_rdy_vec[3'd7] = 1'd0;
		recv_const_rdy_vec[3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd0) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd0][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd1) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd1][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd2) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd2][3'd7] = 1'd0;
		basicfu_e__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
		basicfu_e__recv_in__val[(3 - 2'd3) + 0+:1] = 1'd0;
		recv_in_rdy_vec[2'd3][3'd7] = 1'd0;
		send_out__val[(1 - 1'd0) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd0) + 0) * 19+:19] = 19'h00000;
		send_out__val[(1 - 1'd1) + 0+:1] = 1'd0;
		send_out__msg[((1 - 1'd1) + 0) * 19+:19] = 19'h00000;
		recv_opt__rdy = 1'd0;
		__tmpvar__route_and_aggregate_any_composite = 1'd0;
		if (template_a__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (template_b__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (template_c__is_composite_out)
			__tmpvar__route_and_aggregate_any_composite = 1'd1;
		if (__tmpvar__route_and_aggregate_any_composite) begin
			if (template_a__is_composite_out) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (template_b__is_composite_out) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (template_c__is_composite_out) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
		end
		else if (recv_opt__val & (prologue_count_inport == 3'd0)) begin
			if (recv_opt__msg[142-:7] == 7'd90) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd91) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd92) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd93) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd94) begin
				template_c__recv_opt__val = recv_opt__val;
				template_c__recv_opt__msg = recv_opt__msg;
				template_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd2] = template_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd2] = template_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd2] = template_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd2] = template_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_c__recv_const__msg = recv_const__msg;
				template_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd2] = template_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd2] = template_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd95) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd96) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd2) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd12) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd13) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd14) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd16) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd25) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd28) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd33) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd45) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd46) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd47) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd58) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd60) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd61) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd62) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd63) begin
				template_b__recv_opt__val = recv_opt__val;
				template_b__recv_opt__msg = recv_opt__msg;
				template_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd1] = template_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd1] = template_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd1] = template_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd1] = template_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_b__recv_const__msg = recv_const__msg;
				template_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd1] = template_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd1] = template_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd84) begin
				template_a__recv_opt__val = recv_opt__val;
				template_a__recv_opt__msg = recv_opt__msg;
				template_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd0] = template_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd0] = template_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd0] = template_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				template_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				template_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd0] = template_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				template_a__recv_const__msg = recv_const__msg;
				template_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd0] = template_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd0] = template_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd5) begin
				basicfu_b__recv_opt__val = recv_opt__val;
				basicfu_b__recv_opt__msg = recv_opt__msg;
				basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_b__recv_const__msg = recv_const__msg;
				basicfu_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd4] = basicfu_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd4] = basicfu_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd6) begin
				basicfu_b__recv_opt__val = recv_opt__val;
				basicfu_b__recv_opt__msg = recv_opt__msg;
				basicfu_b__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_b__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_b__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd4] = basicfu_b__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_b__recv_const__msg = recv_const__msg;
				basicfu_b__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd4] = basicfu_b__recv_const__rdy;
				recv_opt_rdy_vec[3'd4] = basicfu_b__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd7) begin
				basicfu_a__recv_opt__val = recv_opt__val;
				basicfu_a__recv_opt__msg = recv_opt__msg;
				basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_a__recv_const__msg = recv_const__msg;
				basicfu_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd3] = basicfu_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd3] = basicfu_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd8) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd9) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd10) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd11) begin
				basicfu_c__recv_opt__val = recv_opt__val;
				basicfu_c__recv_opt__msg = recv_opt__msg;
				basicfu_c__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_c__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_c__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd5] = basicfu_c__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_c__recv_const__msg = recv_const__msg;
				basicfu_c__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd5] = basicfu_c__recv_const__rdy;
				recv_opt_rdy_vec[3'd5] = basicfu_c__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd27) begin
				basicfu_d__recv_opt__val = recv_opt__val;
				basicfu_d__recv_opt__msg = recv_opt__msg;
				basicfu_d__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_d__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_d__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd6] = basicfu_d__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_d__recv_const__msg = recv_const__msg;
				basicfu_d__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd6] = basicfu_d__recv_const__rdy;
				recv_opt_rdy_vec[3'd6] = basicfu_d__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd29) begin
				basicfu_a__recv_opt__val = recv_opt__val;
				basicfu_a__recv_opt__msg = recv_opt__msg;
				basicfu_a__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_a__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_a__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd3] = basicfu_a__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_a__recv_const__msg = recv_const__msg;
				basicfu_a__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd3] = basicfu_a__recv_const__rdy;
				recv_opt_rdy_vec[3'd3] = basicfu_a__recv_opt__rdy;
			end
			if (recv_opt__msg[142-:7] == 7'd35) begin
				basicfu_e__recv_opt__val = recv_opt__val;
				basicfu_e__recv_opt__msg = recv_opt__msg;
				basicfu_e__recv_in__msg[((3 - 2'd0) + 0) * 19+:19] = recv_in__msg[((3 - 2'd0) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd0) + 0+:1] = recv_in__val[(3 - 2'd0) + 0+:1];
				recv_in_rdy_vec[2'd0][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd0) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd1) + 0) * 19+:19] = recv_in__msg[((3 - 2'd1) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd1) + 0+:1] = recv_in__val[(3 - 2'd1) + 0+:1];
				recv_in_rdy_vec[2'd1][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd1) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd2) + 0) * 19+:19] = recv_in__msg[((3 - 2'd2) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd2) + 0+:1] = recv_in__val[(3 - 2'd2) + 0+:1];
				recv_in_rdy_vec[2'd2][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd2) + 0+:1];
				basicfu_e__recv_in__msg[((3 - 2'd3) + 0) * 19+:19] = recv_in__msg[((3 - 2'd3) + 0) * 19+:19];
				basicfu_e__recv_in__val[(3 - 2'd3) + 0+:1] = recv_in__val[(3 - 2'd3) + 0+:1];
				recv_in_rdy_vec[2'd3][3'd7] = basicfu_e__recv_in__rdy[(3 - 2'd3) + 0+:1];
				basicfu_e__recv_const__msg = recv_const__msg;
				basicfu_e__recv_const__val = recv_const__val;
				recv_const_rdy_vec[3'd7] = basicfu_e__recv_const__rdy;
				recv_opt_rdy_vec[3'd7] = basicfu_e__recv_opt__rdy;
			end
		end
		recv_opt__rdy = |recv_opt_rdy_vec | (prologue_count_inport != 3'd0);
		recv_in__rdy[(3 - 2'd0) + 0+:1] = |recv_in_rdy_vec[2'd0];
		recv_in__rdy[(3 - 2'd1) + 0+:1] = |recv_in_rdy_vec[2'd1];
		recv_in__rdy[(3 - 2'd2) + 0+:1] = |recv_in_rdy_vec[2'd2];
		recv_in__rdy[(3 - 2'd3) + 0+:1] = |recv_in_rdy_vec[2'd3];
		recv_const__rdy = |recv_const_rdy_vec;
		if (template_a__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_a__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_a__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_a__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_a__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_a__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_a__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_a__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (template_b__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_b__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_b__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_b__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_b__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_b__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_b__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_b__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (template_c__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = template_c__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = template_c__send_out__val[(1 - 1'd0) + 0+:1];
		end
		template_c__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (template_c__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = template_c__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = template_c__send_out__val[(1 - 1'd1) + 0+:1];
		end
		template_c__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_a__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_a__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_a__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_a__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_a__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_a__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_a__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_a__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_b__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_b__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_b__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_b__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_b__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_b__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_b__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_b__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_c__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_c__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_c__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_c__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_c__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_c__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_c__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_c__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_d__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_d__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_d__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_d__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_d__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_d__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_d__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_d__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
		if (basicfu_e__send_out__val[(1 - 1'd0) + 0+:1]) begin
			send_out__msg[((1 - 1'd0) + 0) * 19+:19] = basicfu_e__send_out__msg[((1 - 1'd0) + 0) * 19+:19];
			send_out__val[(1 - 1'd0) + 0+:1] = basicfu_e__send_out__val[(1 - 1'd0) + 0+:1];
		end
		basicfu_e__send_out__rdy[(1 - 1'd0) + 0+:1] = send_out__rdy[(1 - 1'd0) + 0+:1];
		if (basicfu_e__send_out__val[(1 - 1'd1) + 0+:1]) begin
			send_out__msg[((1 - 1'd1) + 0) * 19+:19] = basicfu_e__send_out__msg[((1 - 1'd1) + 0) * 19+:19];
			send_out__val[(1 - 1'd1) + 0+:1] = basicfu_e__send_out__val[(1 - 1'd1) + 0+:1];
		end
		basicfu_e__send_out__rdy[(1 - 1'd1) + 0+:1] = send_out__rdy[(1 - 1'd1) + 0+:1];
	end
	assign template_a__clk = clk;
	assign template_a__reset = reset;
	assign template_b__clk = clk;
	assign template_b__reset = reset;
	assign template_c__clk = clk;
	assign template_c__reset = reset;
	assign basicfu_a__clk = clk;
	assign basicfu_a__reset = reset;
	assign basicfu_b__clk = clk;
	assign basicfu_b__reset = reset;
	assign basicfu_c__clk = clk;
	assign basicfu_c__reset = reset;
	assign basicfu_d__clk = clk;
	assign basicfu_d__reset = reset;
	assign basicfu_e__clk = clk;
	assign basicfu_e__reset = reset;
	assign to_mem_raddr__msg[112+:8] = template_a__to_mem_raddr__msg[24+:8];
	assign template_a__to_mem_raddr__rdy[3+:1] = to_mem_raddr__rdy[14+:1];
	assign to_mem_raddr__val[14+:1] = template_a__to_mem_raddr__val[3+:1];
	assign template_a__from_mem_rdata__msg[57+:19] = from_mem_rdata__msg[266+:19];
	assign from_mem_rdata__rdy[14+:1] = template_a__from_mem_rdata__rdy[3+:1];
	assign template_a__from_mem_rdata__val[3+:1] = from_mem_rdata__val[14+:1];
	assign to_mem_waddr__msg[112+:8] = template_a__to_mem_waddr__msg[24+:8];
	assign template_a__to_mem_waddr__rdy[3+:1] = to_mem_waddr__rdy[14+:1];
	assign to_mem_waddr__val[14+:1] = template_a__to_mem_waddr__val[3+:1];
	assign to_mem_wdata__msg[266+:19] = template_a__to_mem_wdata__msg[57+:19];
	assign template_a__to_mem_wdata__rdy[3+:1] = to_mem_wdata__rdy[14+:1];
	assign to_mem_wdata__val[14+:1] = template_a__to_mem_wdata__val[3+:1];
	assign template_a__clear[3+:1] = clear[14+:1];
	assign to_mem_raddr__msg[104+:8] = template_a__to_mem_raddr__msg[16+:8];
	assign template_a__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[13+:1];
	assign to_mem_raddr__val[13+:1] = template_a__to_mem_raddr__val[2+:1];
	assign template_a__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[247+:19];
	assign from_mem_rdata__rdy[13+:1] = template_a__from_mem_rdata__rdy[2+:1];
	assign template_a__from_mem_rdata__val[2+:1] = from_mem_rdata__val[13+:1];
	assign to_mem_waddr__msg[104+:8] = template_a__to_mem_waddr__msg[16+:8];
	assign template_a__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[13+:1];
	assign to_mem_waddr__val[13+:1] = template_a__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[247+:19] = template_a__to_mem_wdata__msg[38+:19];
	assign template_a__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[13+:1];
	assign to_mem_wdata__val[13+:1] = template_a__to_mem_wdata__val[2+:1];
	assign template_a__clear[2+:1] = clear[13+:1];
	assign to_mem_raddr__msg[96+:8] = template_a__to_mem_raddr__msg[8+:8];
	assign template_a__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[12+:1];
	assign to_mem_raddr__val[12+:1] = template_a__to_mem_raddr__val[1+:1];
	assign template_a__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[228+:19];
	assign from_mem_rdata__rdy[12+:1] = template_a__from_mem_rdata__rdy[1+:1];
	assign template_a__from_mem_rdata__val[1+:1] = from_mem_rdata__val[12+:1];
	assign to_mem_waddr__msg[96+:8] = template_a__to_mem_waddr__msg[8+:8];
	assign template_a__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[12+:1];
	assign to_mem_waddr__val[12+:1] = template_a__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[228+:19] = template_a__to_mem_wdata__msg[19+:19];
	assign template_a__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[12+:1];
	assign to_mem_wdata__val[12+:1] = template_a__to_mem_wdata__val[1+:1];
	assign template_a__clear[1+:1] = clear[12+:1];
	assign to_mem_raddr__msg[88+:8] = template_a__to_mem_raddr__msg[0+:8];
	assign template_a__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[11+:1];
	assign to_mem_raddr__val[11+:1] = template_a__to_mem_raddr__val[0+:1];
	assign template_a__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[209+:19];
	assign from_mem_rdata__rdy[11+:1] = template_a__from_mem_rdata__rdy[0+:1];
	assign template_a__from_mem_rdata__val[0+:1] = from_mem_rdata__val[11+:1];
	assign to_mem_waddr__msg[88+:8] = template_a__to_mem_waddr__msg[0+:8];
	assign template_a__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[11+:1];
	assign to_mem_waddr__val[11+:1] = template_a__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[209+:19] = template_a__to_mem_wdata__msg[0+:19];
	assign template_a__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[11+:1];
	assign to_mem_wdata__val[11+:1] = template_a__to_mem_wdata__val[0+:1];
	assign template_a__clear[0+:1] = clear[11+:1];
	assign to_mem_raddr__msg[80+:8] = template_b__to_mem_raddr__msg[16+:8];
	assign template_b__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[10+:1];
	assign to_mem_raddr__val[10+:1] = template_b__to_mem_raddr__val[2+:1];
	assign template_b__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[190+:19];
	assign from_mem_rdata__rdy[10+:1] = template_b__from_mem_rdata__rdy[2+:1];
	assign template_b__from_mem_rdata__val[2+:1] = from_mem_rdata__val[10+:1];
	assign to_mem_waddr__msg[80+:8] = template_b__to_mem_waddr__msg[16+:8];
	assign template_b__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[10+:1];
	assign to_mem_waddr__val[10+:1] = template_b__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[190+:19] = template_b__to_mem_wdata__msg[38+:19];
	assign template_b__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[10+:1];
	assign to_mem_wdata__val[10+:1] = template_b__to_mem_wdata__val[2+:1];
	assign template_b__clear[2+:1] = clear[10+:1];
	assign to_mem_raddr__msg[72+:8] = template_b__to_mem_raddr__msg[8+:8];
	assign template_b__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[9+:1];
	assign to_mem_raddr__val[9+:1] = template_b__to_mem_raddr__val[1+:1];
	assign template_b__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[171+:19];
	assign from_mem_rdata__rdy[9+:1] = template_b__from_mem_rdata__rdy[1+:1];
	assign template_b__from_mem_rdata__val[1+:1] = from_mem_rdata__val[9+:1];
	assign to_mem_waddr__msg[72+:8] = template_b__to_mem_waddr__msg[8+:8];
	assign template_b__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[9+:1];
	assign to_mem_waddr__val[9+:1] = template_b__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[171+:19] = template_b__to_mem_wdata__msg[19+:19];
	assign template_b__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[9+:1];
	assign to_mem_wdata__val[9+:1] = template_b__to_mem_wdata__val[1+:1];
	assign template_b__clear[1+:1] = clear[9+:1];
	assign to_mem_raddr__msg[64+:8] = template_b__to_mem_raddr__msg[0+:8];
	assign template_b__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[8+:1];
	assign to_mem_raddr__val[8+:1] = template_b__to_mem_raddr__val[0+:1];
	assign template_b__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[152+:19];
	assign from_mem_rdata__rdy[8+:1] = template_b__from_mem_rdata__rdy[0+:1];
	assign template_b__from_mem_rdata__val[0+:1] = from_mem_rdata__val[8+:1];
	assign to_mem_waddr__msg[64+:8] = template_b__to_mem_waddr__msg[0+:8];
	assign template_b__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[8+:1];
	assign to_mem_waddr__val[8+:1] = template_b__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[152+:19] = template_b__to_mem_wdata__msg[0+:19];
	assign template_b__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[8+:1];
	assign to_mem_wdata__val[8+:1] = template_b__to_mem_wdata__val[0+:1];
	assign template_b__clear[0+:1] = clear[8+:1];
	assign to_mem_raddr__msg[56+:8] = template_c__to_mem_raddr__msg[16+:8];
	assign template_c__to_mem_raddr__rdy[2+:1] = to_mem_raddr__rdy[7+:1];
	assign to_mem_raddr__val[7+:1] = template_c__to_mem_raddr__val[2+:1];
	assign template_c__from_mem_rdata__msg[38+:19] = from_mem_rdata__msg[133+:19];
	assign from_mem_rdata__rdy[7+:1] = template_c__from_mem_rdata__rdy[2+:1];
	assign template_c__from_mem_rdata__val[2+:1] = from_mem_rdata__val[7+:1];
	assign to_mem_waddr__msg[56+:8] = template_c__to_mem_waddr__msg[16+:8];
	assign template_c__to_mem_waddr__rdy[2+:1] = to_mem_waddr__rdy[7+:1];
	assign to_mem_waddr__val[7+:1] = template_c__to_mem_waddr__val[2+:1];
	assign to_mem_wdata__msg[133+:19] = template_c__to_mem_wdata__msg[38+:19];
	assign template_c__to_mem_wdata__rdy[2+:1] = to_mem_wdata__rdy[7+:1];
	assign to_mem_wdata__val[7+:1] = template_c__to_mem_wdata__val[2+:1];
	assign template_c__clear[2+:1] = clear[7+:1];
	assign to_mem_raddr__msg[48+:8] = template_c__to_mem_raddr__msg[8+:8];
	assign template_c__to_mem_raddr__rdy[1+:1] = to_mem_raddr__rdy[6+:1];
	assign to_mem_raddr__val[6+:1] = template_c__to_mem_raddr__val[1+:1];
	assign template_c__from_mem_rdata__msg[19+:19] = from_mem_rdata__msg[114+:19];
	assign from_mem_rdata__rdy[6+:1] = template_c__from_mem_rdata__rdy[1+:1];
	assign template_c__from_mem_rdata__val[1+:1] = from_mem_rdata__val[6+:1];
	assign to_mem_waddr__msg[48+:8] = template_c__to_mem_waddr__msg[8+:8];
	assign template_c__to_mem_waddr__rdy[1+:1] = to_mem_waddr__rdy[6+:1];
	assign to_mem_waddr__val[6+:1] = template_c__to_mem_waddr__val[1+:1];
	assign to_mem_wdata__msg[114+:19] = template_c__to_mem_wdata__msg[19+:19];
	assign template_c__to_mem_wdata__rdy[1+:1] = to_mem_wdata__rdy[6+:1];
	assign to_mem_wdata__val[6+:1] = template_c__to_mem_wdata__val[1+:1];
	assign template_c__clear[1+:1] = clear[6+:1];
	assign to_mem_raddr__msg[40+:8] = template_c__to_mem_raddr__msg[0+:8];
	assign template_c__to_mem_raddr__rdy[0+:1] = to_mem_raddr__rdy[5+:1];
	assign to_mem_raddr__val[5+:1] = template_c__to_mem_raddr__val[0+:1];
	assign template_c__from_mem_rdata__msg[0+:19] = from_mem_rdata__msg[95+:19];
	assign from_mem_rdata__rdy[5+:1] = template_c__from_mem_rdata__rdy[0+:1];
	assign template_c__from_mem_rdata__val[0+:1] = from_mem_rdata__val[5+:1];
	assign to_mem_waddr__msg[40+:8] = template_c__to_mem_waddr__msg[0+:8];
	assign template_c__to_mem_waddr__rdy[0+:1] = to_mem_waddr__rdy[5+:1];
	assign to_mem_waddr__val[5+:1] = template_c__to_mem_waddr__val[0+:1];
	assign to_mem_wdata__msg[95+:19] = template_c__to_mem_wdata__msg[0+:19];
	assign template_c__to_mem_wdata__rdy[0+:1] = to_mem_wdata__rdy[5+:1];
	assign to_mem_wdata__val[5+:1] = template_c__to_mem_wdata__val[0+:1];
	assign template_c__clear[0+:1] = clear[5+:1];
	assign to_mem_raddr__msg[32+:8] = basicfu_a__to_mem_raddr__msg;
	assign basicfu_a__to_mem_raddr__rdy = to_mem_raddr__rdy[4+:1];
	assign to_mem_raddr__val[4+:1] = basicfu_a__to_mem_raddr__val;
	assign basicfu_a__from_mem_rdata__msg = from_mem_rdata__msg[76+:19];
	assign from_mem_rdata__rdy[4+:1] = basicfu_a__from_mem_rdata__rdy;
	assign basicfu_a__from_mem_rdata__val = from_mem_rdata__val[4+:1];
	assign to_mem_waddr__msg[32+:8] = basicfu_a__to_mem_waddr__msg;
	assign basicfu_a__to_mem_waddr__rdy = to_mem_waddr__rdy[4+:1];
	assign to_mem_waddr__val[4+:1] = basicfu_a__to_mem_waddr__val;
	assign to_mem_wdata__msg[76+:19] = basicfu_a__to_mem_wdata__msg;
	assign basicfu_a__to_mem_wdata__rdy = to_mem_wdata__rdy[4+:1];
	assign to_mem_wdata__val[4+:1] = basicfu_a__to_mem_wdata__val;
	assign basicfu_a__clear = clear[4+:1];
	assign to_mem_raddr__msg[24+:8] = basicfu_b__to_mem_raddr__msg;
	assign basicfu_b__to_mem_raddr__rdy = to_mem_raddr__rdy[3+:1];
	assign to_mem_raddr__val[3+:1] = basicfu_b__to_mem_raddr__val;
	assign basicfu_b__from_mem_rdata__msg = from_mem_rdata__msg[57+:19];
	assign from_mem_rdata__rdy[3+:1] = basicfu_b__from_mem_rdata__rdy;
	assign basicfu_b__from_mem_rdata__val = from_mem_rdata__val[3+:1];
	assign to_mem_waddr__msg[24+:8] = basicfu_b__to_mem_waddr__msg;
	assign basicfu_b__to_mem_waddr__rdy = to_mem_waddr__rdy[3+:1];
	assign to_mem_waddr__val[3+:1] = basicfu_b__to_mem_waddr__val;
	assign to_mem_wdata__msg[57+:19] = basicfu_b__to_mem_wdata__msg;
	assign basicfu_b__to_mem_wdata__rdy = to_mem_wdata__rdy[3+:1];
	assign to_mem_wdata__val[3+:1] = basicfu_b__to_mem_wdata__val;
	assign basicfu_b__clear = clear[3+:1];
	assign to_mem_raddr__msg[16+:8] = basicfu_c__to_mem_raddr__msg;
	assign basicfu_c__to_mem_raddr__rdy = to_mem_raddr__rdy[2+:1];
	assign to_mem_raddr__val[2+:1] = basicfu_c__to_mem_raddr__val;
	assign basicfu_c__from_mem_rdata__msg = from_mem_rdata__msg[38+:19];
	assign from_mem_rdata__rdy[2+:1] = basicfu_c__from_mem_rdata__rdy;
	assign basicfu_c__from_mem_rdata__val = from_mem_rdata__val[2+:1];
	assign to_mem_waddr__msg[16+:8] = basicfu_c__to_mem_waddr__msg;
	assign basicfu_c__to_mem_waddr__rdy = to_mem_waddr__rdy[2+:1];
	assign to_mem_waddr__val[2+:1] = basicfu_c__to_mem_waddr__val;
	assign to_mem_wdata__msg[38+:19] = basicfu_c__to_mem_wdata__msg;
	assign basicfu_c__to_mem_wdata__rdy = to_mem_wdata__rdy[2+:1];
	assign to_mem_wdata__val[2+:1] = basicfu_c__to_mem_wdata__val;
	assign basicfu_c__clear = clear[2+:1];
	assign to_mem_raddr__msg[8+:8] = basicfu_d__to_mem_raddr__msg;
	assign basicfu_d__to_mem_raddr__rdy = to_mem_raddr__rdy[1+:1];
	assign to_mem_raddr__val[1+:1] = basicfu_d__to_mem_raddr__val;
	assign basicfu_d__from_mem_rdata__msg = from_mem_rdata__msg[19+:19];
	assign from_mem_rdata__rdy[1+:1] = basicfu_d__from_mem_rdata__rdy;
	assign basicfu_d__from_mem_rdata__val = from_mem_rdata__val[1+:1];
	assign to_mem_waddr__msg[8+:8] = basicfu_d__to_mem_waddr__msg;
	assign basicfu_d__to_mem_waddr__rdy = to_mem_waddr__rdy[1+:1];
	assign to_mem_waddr__val[1+:1] = basicfu_d__to_mem_waddr__val;
	assign to_mem_wdata__msg[19+:19] = basicfu_d__to_mem_wdata__msg;
	assign basicfu_d__to_mem_wdata__rdy = to_mem_wdata__rdy[1+:1];
	assign to_mem_wdata__val[1+:1] = basicfu_d__to_mem_wdata__val;
	assign basicfu_d__clear = clear[1+:1];
	assign to_mem_raddr__msg[0+:8] = basicfu_e__to_mem_raddr__msg;
	assign basicfu_e__to_mem_raddr__rdy = to_mem_raddr__rdy[0+:1];
	assign to_mem_raddr__val[0+:1] = basicfu_e__to_mem_raddr__val;
	assign basicfu_e__from_mem_rdata__msg = from_mem_rdata__msg[0+:19];
	assign from_mem_rdata__rdy[0+:1] = basicfu_e__from_mem_rdata__rdy;
	assign basicfu_e__from_mem_rdata__val = from_mem_rdata__val[0+:1];
	assign to_mem_waddr__msg[0+:8] = basicfu_e__to_mem_waddr__msg;
	assign basicfu_e__to_mem_waddr__rdy = to_mem_waddr__rdy[0+:1];
	assign to_mem_waddr__val[0+:1] = basicfu_e__to_mem_waddr__val;
	assign to_mem_wdata__msg[0+:19] = basicfu_e__to_mem_wdata__msg;
	assign basicfu_e__to_mem_wdata__rdy = to_mem_wdata__rdy[0+:1];
	assign to_mem_wdata__val[0+:1] = basicfu_e__to_mem_wdata__val;
	assign basicfu_e__clear = clear[0+:1];
	assign template_a__tile_id = tile_id;
	assign template_a__ctrl_addr_inport = ctrl_addr_inport;
	assign template_a__prologue_count_inport = prologue_count_inport;
	assign template_b__tile_id = tile_id;
	assign template_b__ctrl_addr_inport = ctrl_addr_inport;
	assign template_b__prologue_count_inport = prologue_count_inport;
	assign template_c__tile_id = tile_id;
	assign template_c__ctrl_addr_inport = ctrl_addr_inport;
	assign template_c__prologue_count_inport = prologue_count_inport;
	assign basicfu_a__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_b__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_c__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_d__ctrl_addr_inport = ctrl_addr_inport;
	assign basicfu_e__ctrl_addr_inport = ctrl_addr_inport;
	initial _sv2v_0 = 0;
endmodule
module CrossbarRTL__115b6fc3183e8f59 (
	cgra_id,
	clear,
	clk,
	compute_done,
	crossbar_id,
	crossbar_outport,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] compute_done;
	input wire [0:0] crossbar_id;
	input wire [23:0] crossbar_outport;
	input wire [3:0] ctrl_addr_inport;
	input wire [95:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [37:0] recv_data__msg;
	output reg [1:0] recv_data__rdy;
	input wire [1:0] recv_data__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [227:0] send_data__msg;
	input wire [11:0] send_data__rdy;
	output reg [11:0] send_data__val;
	localparam [1:0] __const__num_inports_at_update_signal = 2'd2;
	localparam [3:0] __const__num_outports_at_update_signal = 4'd12;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter = 5'd16;
	localparam [1:0] __const__num_inports_at_update_prologue_counter = 2'd2;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter_next = 5'd16;
	localparam [1:0] __const__num_inports_at_update_prologue_counter_next = 2'd2;
	localparam [3:0] __const__num_outports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_accepted_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_allowing_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_or_valid_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_in_dir_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_rdy_vector = 4'd12;
	localparam [3:0] __const__outport_towards_local_base_id_at_update_rdy_vector = 4'd8;
	localparam [3:0] __const__num_outports_at_update_valid_vector = 4'd12;
	localparam [1:0] __const__num_inports_at_update_recv_required_vector = 2'd2;
	localparam [3:0] __const__num_outports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_required_vector = 4'd12;
	reg [0:0] all_send_accepted;
	reg [1:0] in_dir [0:11];
	reg [0:0] in_dir_local [0:11];
	reg [11:0] prologue_allowing_vector;
	wire [2:0] prologue_count_wire [0:15][0:1];
	reg [2:0] prologue_counter [0:15][0:1];
	reg [2:0] prologue_counter_next [0:15][0:1];
	wire [18:0] recv_data_msg [0:1];
	wire [0:0] recv_data_val [0:1];
	reg [1:0] recv_required_vector;
	reg [11:0] recv_valid_or_prologue_allowing_vector;
	reg [11:0] recv_valid_vector;
	reg [11:0] send_accepted;
	reg [11:0] send_accepted_next;
	reg [11:0] send_rdy_vector;
	reg [11:0] send_required_vector;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : update_in_dir_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = 2'd0;
					in_dir_local[sv2v_cast_4(i)] = 1'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = crossbar_outport[(11 - sv2v_cast_4(i)) * 2+:2];
					if (in_dir[sv2v_cast_4(i)] > 2'd0)
						in_dir_local[sv2v_cast_4(i)] = sv2v_cast_1(in_dir[sv2v_cast_4(i)] - 2'd1);
				end
		end
	end
	always @(*) begin : update_prologue_allowing_vector
		if (_sv2v_0)
			;
		prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_allowing_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					prologue_allowing_vector[sv2v_cast_4(i)] = prologue_counter[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]] < prologue_count_wire[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]];
				else
					prologue_allowing_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_prologue_counter_next
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_4
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter_next; addr = addr + 1'd1)
				begin : sv2v_autoblock_5
					reg [31:0] i;
					for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter_next; i = i + 1'd1)
						begin
							prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)];
							begin : sv2v_autoblock_6
								reg [31:0] j;
								for (j = 1'd0; j < __const__num_outports_at_update_prologue_counter_next; j = j + 1'd1)
									if ((((recv_opt__rdy & (in_dir[sv2v_cast_4(j)] > 2'd0)) & (in_dir_local[sv2v_cast_4(j)] == sv2v_cast_1(i))) & (sv2v_cast_4(addr) == ctrl_addr_inport)) & (prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] < prologue_count_wire[sv2v_cast_4(addr)][sv2v_cast_1(i)]))
										prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] + 3'd1;
							end
						end
				end
		end
	end
	always @(*) begin : update_prologue_or_valid_vector
		if (_sv2v_0)
			;
		recv_valid_or_prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_7
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_or_valid_vector; i = i + 1'd1)
				recv_valid_or_prologue_allowing_vector[sv2v_cast_4(i)] = recv_valid_vector[sv2v_cast_4(i)] | prologue_allowing_vector[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : update_rdy_vector
		if (_sv2v_0)
			;
		send_rdy_vector = 12'd0;
		begin : sv2v_autoblock_8
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_rdy_vector; i = i + 1'd1)
				if ((in_dir[sv2v_cast_4(i)] > 2'd0) & (~compute_done | (sv2v_cast_4(i) < __const__outport_towards_local_base_id_at_update_rdy_vector)))
					send_rdy_vector[sv2v_cast_4(i)] = send_data__rdy[11 - sv2v_cast_4(i)+:1];
				else
					send_rdy_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_recv_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_9
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_recv_required_vector; i = i + 1'd1)
				recv_required_vector[sv2v_cast_1(i)] = 1'd0;
		end
		begin : sv2v_autoblock_10
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_recv_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					recv_required_vector[in_dir_local[sv2v_cast_4(i)]] = 1'd1;
		end
	end
	always @(*) begin : update_send_accepted_next
		if (_sv2v_0)
			;
		send_accepted_next = send_accepted;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_send_accepted_next; i = i + 1'd1)
					if (((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & send_data__rdy[11 - sv2v_cast_4(i)+:1]) & send_data__val[11 - sv2v_cast_4(i)+:1])
						send_accepted_next[sv2v_cast_4(i)] = 1'd1;
			end
			if (recv_opt__rdy)
				send_accepted_next = 12'd0;
		end
		else
			send_accepted_next = 12'd0;
	end
	always @(*) begin : update_send_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_12
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				send_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_13
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					send_required_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_signal
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_14
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
				recv_data__rdy[1 - sv2v_cast_1(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_15
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
				begin
					send_data__val[11 - sv2v_cast_4(i)+:1] = 1'd0;
					send_data__msg[(11 - sv2v_cast_4(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_opt__rdy = 1'd0;
		all_send_accepted = 1'd0;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			all_send_accepted = 1'd1;
			begin : sv2v_autoblock_16
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					if ((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & ~send_rdy_vector[sv2v_cast_4(i)])
						all_send_accepted = 1'd0;
			end
			begin : sv2v_autoblock_17
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
					recv_data__rdy[1 - sv2v_cast_1(i)+:1] = (&recv_valid_vector & all_send_accepted) & recv_required_vector[sv2v_cast_1(i)];
			end
			begin : sv2v_autoblock_18
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					begin
						send_data__val[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)];
						if ((&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)]) begin
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 18-:16] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][18-:16];
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 2] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][2];
						end
					end
			end
			recv_opt__rdy = all_send_accepted & (&recv_valid_or_prologue_allowing_vector);
		end
	end
	always @(*) begin : update_valid_vector
		if (_sv2v_0)
			;
		recv_valid_vector = 12'd0;
		begin : sv2v_autoblock_19
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_valid_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 2'd0)
					recv_valid_vector[sv2v_cast_4(i)] = recv_data_val[in_dir_local[sv2v_cast_4(i)]];
				else
					recv_valid_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(posedge clk) begin : update_prologue_counter
		if (reset | clear) begin
			begin : sv2v_autoblock_20
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_21
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= 3'd0;
					end
			end
			send_accepted <= 12'd0;
		end
		else begin
			begin : sv2v_autoblock_22
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_23
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_1(i)] <= prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_1(i)];
					end
			end
			send_accepted <= send_accepted_next;
		end
	end
	assign recv_data_msg[0] = recv_data__msg[19+:19];
	assign recv_data_val[0] = recv_data__val[1+:1];
	assign recv_data_msg[1] = recv_data__msg[0+:19];
	assign recv_data_val[1] = recv_data__val[0+:1];
	assign prologue_count_wire[0][0] = prologue_count_inport[93+:3];
	assign prologue_count_wire[0][1] = prologue_count_inport[90+:3];
	assign prologue_count_wire[1][0] = prologue_count_inport[87+:3];
	assign prologue_count_wire[1][1] = prologue_count_inport[84+:3];
	assign prologue_count_wire[2][0] = prologue_count_inport[81+:3];
	assign prologue_count_wire[2][1] = prologue_count_inport[78+:3];
	assign prologue_count_wire[3][0] = prologue_count_inport[75+:3];
	assign prologue_count_wire[3][1] = prologue_count_inport[72+:3];
	assign prologue_count_wire[4][0] = prologue_count_inport[69+:3];
	assign prologue_count_wire[4][1] = prologue_count_inport[66+:3];
	assign prologue_count_wire[5][0] = prologue_count_inport[63+:3];
	assign prologue_count_wire[5][1] = prologue_count_inport[60+:3];
	assign prologue_count_wire[6][0] = prologue_count_inport[57+:3];
	assign prologue_count_wire[6][1] = prologue_count_inport[54+:3];
	assign prologue_count_wire[7][0] = prologue_count_inport[51+:3];
	assign prologue_count_wire[7][1] = prologue_count_inport[48+:3];
	assign prologue_count_wire[8][0] = prologue_count_inport[45+:3];
	assign prologue_count_wire[8][1] = prologue_count_inport[42+:3];
	assign prologue_count_wire[9][0] = prologue_count_inport[39+:3];
	assign prologue_count_wire[9][1] = prologue_count_inport[36+:3];
	assign prologue_count_wire[10][0] = prologue_count_inport[33+:3];
	assign prologue_count_wire[10][1] = prologue_count_inport[30+:3];
	assign prologue_count_wire[11][0] = prologue_count_inport[27+:3];
	assign prologue_count_wire[11][1] = prologue_count_inport[24+:3];
	assign prologue_count_wire[12][0] = prologue_count_inport[21+:3];
	assign prologue_count_wire[12][1] = prologue_count_inport[18+:3];
	assign prologue_count_wire[13][0] = prologue_count_inport[15+:3];
	assign prologue_count_wire[13][1] = prologue_count_inport[12+:3];
	assign prologue_count_wire[14][0] = prologue_count_inport[9+:3];
	assign prologue_count_wire[14][1] = prologue_count_inport[6+:3];
	assign prologue_count_wire[15][0] = prologue_count_inport[3+:3];
	assign prologue_count_wire[15][1] = prologue_count_inport[0+:3];
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__8d5c207f4f18b76d (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [0:0] __const__reg_bank_id_at_access_registers = 1'd0;
	localparam [0:0] __const__reg_bank_id_at_update_send_val = 1'd0;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_update_send_val) * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__e81d38ec91341cd9 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [0:0] __const__reg_bank_id_at_access_registers = 1'd1;
	localparam [0:0] __const__reg_bank_id_at_update_send_val = 1'd1;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (sv2v_cast_2(__const__reg_bank_id_at_access_registers) * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (sv2v_cast_2(__const__reg_bank_id_at_update_send_val) * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__5e46f80493c26c16 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [1:0] __const__reg_bank_id_at_access_registers = 2'd2;
	localparam [1:0] __const__reg_bank_id_at_update_send_val = 2'd2;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (__const__reg_bank_id_at_access_registers * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (__const__reg_bank_id_at_access_registers * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (__const__reg_bank_id_at_update_send_val * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterBankRTL__448232354cfa0c05 (
	clk,
	inport_opt,
	inport_valid,
	inport_wdata,
	reset,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [2:0] inport_valid;
	input wire [56:0] inport_wdata;
	input wire [0:0] reset;
	output reg [18:0] send_data__msg;
	input wire [0:0] send_data__rdy;
	output reg [0:0] send_data__val;
	localparam [1:0] __const__reg_bank_id_at_access_registers = 2'd3;
	localparam [1:0] __const__reg_bank_id_at_update_send_val = 2'd3;
	wire [0:0] reg_file__clk;
	reg [3:0] reg_file__raddr;
	wire [18:0] reg_file__rdata;
	wire [0:0] reg_file__reset;
	reg [3:0] reg_file__waddr;
	reg [18:0] reg_file__wdata;
	reg [0:0] reg_file__wen;
	RegisterFile__a769b4643274970f reg_file(
		.clk(reg_file__clk),
		.raddr(reg_file__raddr),
		.rdata(reg_file__rdata),
		.reset(reg_file__reset),
		.waddr(reg_file__waddr),
		.wdata(reg_file__wdata),
		.wen(reg_file__wen)
	);
	reg [1:0] __tmpvar__access_registers_read_towards;
	reg [1:0] __tmpvar__access_registers_write_reg_from;
	reg [1:0] __tmpvar__update_send_val_read_towards;
	always @(*) begin : access_registers
		if (_sv2v_0)
			;
		reg_file__raddr[1'd0 * 4+:4] = 4'd0;
		send_data__msg = 19'h00000;
		reg_file__waddr[1'd0 * 4+:4] = 4'd0;
		reg_file__wdata[1'd0 * 19+:19] = 19'h00000;
		reg_file__wen[1'd0+:1] = 1'd0;
		__tmpvar__access_registers_read_towards = inport_opt[16 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (__tmpvar__access_registers_read_towards > 2'd0) begin
			reg_file__raddr[1'd0 * 4+:4] = inport_opt[0 + (__const__reg_bank_id_at_access_registers * 4)+:4];
			send_data__msg = reg_file__rdata[1'd0 * 19+:19];
		end
		__tmpvar__access_registers_write_reg_from = inport_opt[40 + (__const__reg_bank_id_at_access_registers * 2)+:2];
		if (~reset & (__tmpvar__access_registers_write_reg_from > 2'd0)) begin
			if (inport_valid[(2 + 2'd1) - __tmpvar__access_registers_write_reg_from+:1]) begin
				reg_file__waddr[1'd0 * 4+:4] = inport_opt[24 + (__const__reg_bank_id_at_access_registers * 4)+:4];
				reg_file__wdata[1'd0 * 19+:19] = inport_wdata[((2 + 2'd1) - __tmpvar__access_registers_write_reg_from) * 19+:19];
				reg_file__wen[1'd0+:1] = 1'd1;
			end
		end
	end
	always @(*) begin : update_send_val
		if (_sv2v_0)
			;
		send_data__val = 1'd0;
		__tmpvar__update_send_val_read_towards = inport_opt[16 + (__const__reg_bank_id_at_update_send_val * 2)+:2];
		if (~reset & (__tmpvar__update_send_val_read_towards > 2'd0))
			send_data__val = 1'd1;
	end
	assign reg_file__clk = clk;
	assign reg_file__reset = reset;
	initial _sv2v_0 = 0;
endmodule
module RegisterClusterRTL__8e4daa051299f03b (
	clk,
	inport_opt,
	reset,
	recv_data_from_const__msg,
	recv_data_from_const__rdy,
	recv_data_from_const__val,
	recv_data_from_fu_crossbar__msg,
	recv_data_from_fu_crossbar__rdy,
	recv_data_from_fu_crossbar__val,
	recv_data_from_routing_crossbar__msg,
	recv_data_from_routing_crossbar__rdy,
	recv_data_from_routing_crossbar__val,
	send_data_to_fu__msg,
	send_data_to_fu__rdy,
	send_data_to_fu__val,
	send_data_to_routing_crossbar__msg,
	send_data_to_routing_crossbar__rdy,
	send_data_to_routing_crossbar__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [142:0] inport_opt;
	input wire [0:0] reset;
	input wire [75:0] recv_data_from_const__msg;
	output reg [3:0] recv_data_from_const__rdy;
	input wire [3:0] recv_data_from_const__val;
	input wire [75:0] recv_data_from_fu_crossbar__msg;
	output reg [3:0] recv_data_from_fu_crossbar__rdy;
	input wire [3:0] recv_data_from_fu_crossbar__val;
	input wire [75:0] recv_data_from_routing_crossbar__msg;
	output reg [3:0] recv_data_from_routing_crossbar__rdy;
	input wire [3:0] recv_data_from_routing_crossbar__val;
	output reg [75:0] send_data_to_fu__msg;
	input wire [3:0] send_data_to_fu__rdy;
	output reg [3:0] send_data_to_fu__val;
	output reg [75:0] send_data_to_routing_crossbar__msg;
	input wire [3:0] send_data_to_routing_crossbar__rdy;
	output reg [3:0] send_data_to_routing_crossbar__val;
	localparam [2:0] __const__num_reg_banks_at_update_msgs_signals = 3'd4;
	localparam [0:0] __const__kReadTowardsFu = 1'd1;
	localparam [1:0] __const__kReadTowardsBoth = 2'd3;
	localparam [1:0] __const__kReadTowardsRoutingXbar = 2'd2;
	wire [0:0] reg_bank__clk [0:3];
	wire [142:0] reg_bank__inport_opt [0:3];
	wire [2:0] reg_bank__inport_valid [0:3];
	wire [56:0] reg_bank__inport_wdata [0:3];
	wire [0:0] reg_bank__reset [0:3];
	wire [18:0] reg_bank__send_data__msg [0:3];
	reg [0:0] reg_bank__send_data__rdy [0:3];
	wire [0:0] reg_bank__send_data__val [0:3];
	RegisterBankRTL__8d5c207f4f18b76d reg_bank__0(
		.clk(reg_bank__clk[0]),
		.inport_opt(reg_bank__inport_opt[0]),
		.inport_valid(reg_bank__inport_valid[0]),
		.inport_wdata(reg_bank__inport_wdata[0]),
		.reset(reg_bank__reset[0]),
		.send_data__msg(reg_bank__send_data__msg[0]),
		.send_data__rdy(reg_bank__send_data__rdy[0]),
		.send_data__val(reg_bank__send_data__val[0])
	);
	RegisterBankRTL__e81d38ec91341cd9 reg_bank__1(
		.clk(reg_bank__clk[1]),
		.inport_opt(reg_bank__inport_opt[1]),
		.inport_valid(reg_bank__inport_valid[1]),
		.inport_wdata(reg_bank__inport_wdata[1]),
		.reset(reg_bank__reset[1]),
		.send_data__msg(reg_bank__send_data__msg[1]),
		.send_data__rdy(reg_bank__send_data__rdy[1]),
		.send_data__val(reg_bank__send_data__val[1])
	);
	RegisterBankRTL__5e46f80493c26c16 reg_bank__2(
		.clk(reg_bank__clk[2]),
		.inport_opt(reg_bank__inport_opt[2]),
		.inport_valid(reg_bank__inport_valid[2]),
		.inport_wdata(reg_bank__inport_wdata[2]),
		.reset(reg_bank__reset[2]),
		.send_data__msg(reg_bank__send_data__msg[2]),
		.send_data__rdy(reg_bank__send_data__rdy[2]),
		.send_data__val(reg_bank__send_data__val[2])
	);
	RegisterBankRTL__448232354cfa0c05 reg_bank__3(
		.clk(reg_bank__clk[3]),
		.inport_opt(reg_bank__inport_opt[3]),
		.inport_valid(reg_bank__inport_valid[3]),
		.inport_wdata(reg_bank__inport_wdata[3]),
		.reset(reg_bank__reset[3]),
		.send_data__msg(reg_bank__send_data__msg[3]),
		.send_data__rdy(reg_bank__send_data__rdy[3]),
		.send_data__val(reg_bank__send_data__val[3])
	);
	reg [1:0] __tmpvar__update_msgs_signals_read_towards;
	reg [0:0] __tmpvar__update_msgs_signals_reg_towards_fu;
	reg [0:0] __tmpvar__update_msgs_signals_reg_towards_routing_xbar;
	function automatic [1:0] sv2v_cast_2;
		input reg [1:0] inp;
		sv2v_cast_2 = inp;
	endfunction
	always @(*) begin : update_msgs_signals
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_reg_banks_at_update_msgs_signals; i = i + 1'd1)
				begin
					send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = 19'h00000;
					recv_data_from_routing_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					recv_data_from_fu_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					recv_data_from_const__rdy[3 - sv2v_cast_2(i)+:1] = 1'd0;
					send_data_to_fu__val[3 - sv2v_cast_2(i)+:1] = 1'd0;
					send_data_to_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19] = 19'h00000;
					send_data_to_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] = 1'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_reg_banks_at_update_msgs_signals; i = i + 1'd1)
				begin
					__tmpvar__update_msgs_signals_read_towards = inport_opt[16 + (sv2v_cast_2(i) * 2)+:2];
					__tmpvar__update_msgs_signals_reg_towards_fu = (__tmpvar__update_msgs_signals_read_towards == sv2v_cast_2(__const__kReadTowardsFu)) | (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsBoth);
					__tmpvar__update_msgs_signals_reg_towards_routing_xbar = (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsRoutingXbar) | (__tmpvar__update_msgs_signals_read_towards == __const__kReadTowardsBoth);
					if (reg_bank__send_data__val[sv2v_cast_2(i)] & __tmpvar__update_msgs_signals_reg_towards_fu)
						send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = reg_bank__send_data__msg[sv2v_cast_2(i)];
					else if (recv_data_from_routing_crossbar__val[3 - sv2v_cast_2(i)+:1])
						send_data_to_fu__msg[(3 - sv2v_cast_2(i)) * 19+:19] = recv_data_from_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19];
					send_data_to_fu__val[3 - sv2v_cast_2(i)+:1] = recv_data_from_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] | (reg_bank__send_data__val[sv2v_cast_2(i)] & __tmpvar__update_msgs_signals_reg_towards_fu);
					reg_bank__send_data__rdy[sv2v_cast_2(i)] = send_data_to_fu__rdy[3 - sv2v_cast_2(i)+:1];
					recv_data_from_routing_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = send_data_to_fu__rdy[3 - sv2v_cast_2(i)+:1];
					recv_data_from_fu_crossbar__rdy[3 - sv2v_cast_2(i)+:1] = 1'd1;
					recv_data_from_const__rdy[3 - sv2v_cast_2(i)+:1] = 1'd1;
					if (__tmpvar__update_msgs_signals_reg_towards_routing_xbar) begin
						send_data_to_routing_crossbar__msg[(3 - sv2v_cast_2(i)) * 19+:19] = reg_bank__send_data__msg[sv2v_cast_2(i)];
						send_data_to_routing_crossbar__val[3 - sv2v_cast_2(i)+:1] = 1'd1;
					end
				end
		end
	end
	assign reg_bank__clk[0] = clk;
	assign reg_bank__reset[0] = reset;
	assign reg_bank__clk[1] = clk;
	assign reg_bank__reset[1] = reset;
	assign reg_bank__clk[2] = clk;
	assign reg_bank__reset[2] = reset;
	assign reg_bank__clk[3] = clk;
	assign reg_bank__reset[3] = reset;
	assign reg_bank__inport_opt[0] = inport_opt;
	assign reg_bank__inport_wdata[0][38+:19] = recv_data_from_routing_crossbar__msg[57+:19];
	assign reg_bank__inport_wdata[0][19+:19] = recv_data_from_fu_crossbar__msg[57+:19];
	assign reg_bank__inport_wdata[0][0+:19] = recv_data_from_const__msg[57+:19];
	assign reg_bank__inport_valid[0][2+:1] = recv_data_from_routing_crossbar__val[3+:1];
	assign reg_bank__inport_valid[0][1+:1] = recv_data_from_fu_crossbar__val[3+:1];
	assign reg_bank__inport_valid[0][0+:1] = recv_data_from_const__val[3+:1];
	assign reg_bank__inport_opt[1] = inport_opt;
	assign reg_bank__inport_wdata[1][38+:19] = recv_data_from_routing_crossbar__msg[38+:19];
	assign reg_bank__inport_wdata[1][19+:19] = recv_data_from_fu_crossbar__msg[38+:19];
	assign reg_bank__inport_wdata[1][0+:19] = recv_data_from_const__msg[38+:19];
	assign reg_bank__inport_valid[1][2+:1] = recv_data_from_routing_crossbar__val[2+:1];
	assign reg_bank__inport_valid[1][1+:1] = recv_data_from_fu_crossbar__val[2+:1];
	assign reg_bank__inport_valid[1][0+:1] = recv_data_from_const__val[2+:1];
	assign reg_bank__inport_opt[2] = inport_opt;
	assign reg_bank__inport_wdata[2][38+:19] = recv_data_from_routing_crossbar__msg[19+:19];
	assign reg_bank__inport_wdata[2][19+:19] = recv_data_from_fu_crossbar__msg[19+:19];
	assign reg_bank__inport_wdata[2][0+:19] = recv_data_from_const__msg[19+:19];
	assign reg_bank__inport_valid[2][2+:1] = recv_data_from_routing_crossbar__val[1+:1];
	assign reg_bank__inport_valid[2][1+:1] = recv_data_from_fu_crossbar__val[1+:1];
	assign reg_bank__inport_valid[2][0+:1] = recv_data_from_const__val[1+:1];
	assign reg_bank__inport_opt[3] = inport_opt;
	assign reg_bank__inport_wdata[3][38+:19] = recv_data_from_routing_crossbar__msg[0+:19];
	assign reg_bank__inport_wdata[3][19+:19] = recv_data_from_fu_crossbar__msg[0+:19];
	assign reg_bank__inport_wdata[3][0+:19] = recv_data_from_const__msg[0+:19];
	assign reg_bank__inport_valid[3][2+:1] = recv_data_from_routing_crossbar__val[0+:1];
	assign reg_bank__inport_valid[3][1+:1] = recv_data_from_fu_crossbar__val[0+:1];
	assign reg_bank__inport_valid[3][0+:1] = recv_data_from_const__val[0+:1];
	initial _sv2v_0 = 0;
endmodule
module CrossbarRTL__e0c19995a0db79d1 (
	cgra_id,
	clear,
	clk,
	compute_done,
	crossbar_id,
	crossbar_outport,
	ctrl_addr_inport,
	prologue_count_inport,
	reset,
	tile_id,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_opt__msg,
	recv_opt__rdy,
	recv_opt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clear;
	input wire [0:0] clk;
	input wire [0:0] compute_done;
	input wire [0:0] crossbar_id;
	input wire [47:0] crossbar_outport;
	input wire [3:0] ctrl_addr_inport;
	input wire [575:0] prologue_count_inport;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [227:0] recv_data__msg;
	output reg [11:0] recv_data__rdy;
	input wire [11:0] recv_data__val;
	input wire [142:0] recv_opt__msg;
	output reg [0:0] recv_opt__rdy;
	input wire [0:0] recv_opt__val;
	output reg [227:0] send_data__msg;
	input wire [11:0] send_data__rdy;
	output reg [11:0] send_data__val;
	localparam [3:0] __const__num_inports_at_update_signal = 4'd12;
	localparam [3:0] __const__num_outports_at_update_signal = 4'd12;
	localparam [6:0] __const__OPT_START = 7'd0;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter = 5'd16;
	localparam [3:0] __const__num_inports_at_update_prologue_counter = 4'd12;
	localparam [4:0] __const__ctrl_mem_size_at_update_prologue_counter_next = 5'd16;
	localparam [3:0] __const__num_inports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_counter_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_accepted_next = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_allowing_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_prologue_or_valid_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_in_dir_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_rdy_vector = 4'd12;
	localparam [3:0] __const__outport_towards_local_base_id_at_update_rdy_vector = 4'd8;
	localparam [3:0] __const__num_outports_at_update_valid_vector = 4'd12;
	localparam [3:0] __const__num_inports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_recv_required_vector = 4'd12;
	localparam [3:0] __const__num_outports_at_update_send_required_vector = 4'd12;
	reg [0:0] all_send_accepted;
	reg [3:0] in_dir [0:11];
	reg [3:0] in_dir_local [0:11];
	reg [11:0] prologue_allowing_vector;
	wire [2:0] prologue_count_wire [0:15][0:11];
	reg [2:0] prologue_counter [0:15][0:11];
	reg [2:0] prologue_counter_next [0:15][0:11];
	wire [18:0] recv_data_msg [0:11];
	wire [0:0] recv_data_val [0:11];
	reg [11:0] recv_required_vector;
	reg [11:0] recv_valid_or_prologue_allowing_vector;
	reg [11:0] recv_valid_vector;
	reg [11:0] send_accepted;
	reg [11:0] send_accepted_next;
	reg [11:0] send_rdy_vector;
	reg [11:0] send_required_vector;
	function automatic [3:0] sv2v_cast_4;
		input reg [3:0] inp;
		sv2v_cast_4 = inp;
	endfunction
	always @(*) begin : update_in_dir_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = 4'd0;
					in_dir_local[sv2v_cast_4(i)] = 4'd0;
				end
		end
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_in_dir_vector; i = i + 1'd1)
				begin
					in_dir[sv2v_cast_4(i)] = crossbar_outport[(11 - sv2v_cast_4(i)) * 4+:4];
					if (in_dir[sv2v_cast_4(i)] > 4'd0)
						in_dir_local[sv2v_cast_4(i)] = in_dir[sv2v_cast_4(i)] - 4'd1;
				end
		end
	end
	always @(*) begin : update_prologue_allowing_vector
		if (_sv2v_0)
			;
		prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_3
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_allowing_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					prologue_allowing_vector[sv2v_cast_4(i)] = prologue_counter[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]] < prologue_count_wire[ctrl_addr_inport][in_dir_local[sv2v_cast_4(i)]];
				else
					prologue_allowing_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_prologue_counter_next
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_4
			reg [31:0] addr;
			for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter_next; addr = addr + 1'd1)
				begin : sv2v_autoblock_5
					reg [31:0] i;
					for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter_next; i = i + 1'd1)
						begin
							prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)];
							begin : sv2v_autoblock_6
								reg [31:0] j;
								for (j = 1'd0; j < __const__num_outports_at_update_prologue_counter_next; j = j + 1'd1)
									if ((((recv_opt__rdy & (in_dir[sv2v_cast_4(j)] > 4'd0)) & (in_dir_local[sv2v_cast_4(j)] == sv2v_cast_4(i))) & (sv2v_cast_4(addr) == ctrl_addr_inport)) & (prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] < prologue_count_wire[sv2v_cast_4(addr)][sv2v_cast_4(i)]))
										prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)] = prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] + 3'd1;
							end
						end
				end
		end
	end
	always @(*) begin : update_prologue_or_valid_vector
		if (_sv2v_0)
			;
		recv_valid_or_prologue_allowing_vector = 12'd0;
		begin : sv2v_autoblock_7
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_prologue_or_valid_vector; i = i + 1'd1)
				recv_valid_or_prologue_allowing_vector[sv2v_cast_4(i)] = recv_valid_vector[sv2v_cast_4(i)] | prologue_allowing_vector[sv2v_cast_4(i)];
		end
	end
	always @(*) begin : update_rdy_vector
		if (_sv2v_0)
			;
		send_rdy_vector = 12'd0;
		begin : sv2v_autoblock_8
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_rdy_vector; i = i + 1'd1)
				if ((in_dir[sv2v_cast_4(i)] > 4'd0) & (~compute_done | (sv2v_cast_4(i) < __const__outport_towards_local_base_id_at_update_rdy_vector)))
					send_rdy_vector[sv2v_cast_4(i)] = send_data__rdy[11 - sv2v_cast_4(i)+:1];
				else
					send_rdy_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_recv_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_9
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_recv_required_vector; i = i + 1'd1)
				recv_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_10
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_recv_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					recv_required_vector[in_dir_local[sv2v_cast_4(i)]] = 1'd1;
		end
	end
	always @(*) begin : update_send_accepted_next
		if (_sv2v_0)
			;
		send_accepted_next = send_accepted;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			begin : sv2v_autoblock_11
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_send_accepted_next; i = i + 1'd1)
					if (((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & send_data__rdy[11 - sv2v_cast_4(i)+:1]) & send_data__val[11 - sv2v_cast_4(i)+:1])
						send_accepted_next[sv2v_cast_4(i)] = 1'd1;
			end
			if (recv_opt__rdy)
				send_accepted_next = 12'd0;
		end
		else
			send_accepted_next = 12'd0;
	end
	always @(*) begin : update_send_required_vector
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_12
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				send_required_vector[sv2v_cast_4(i)] = 1'd0;
		end
		begin : sv2v_autoblock_13
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_send_required_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					send_required_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(*) begin : update_signal
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_14
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
				recv_data__rdy[11 - sv2v_cast_4(i)+:1] = 1'd0;
		end
		begin : sv2v_autoblock_15
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
				begin
					send_data__val[11 - sv2v_cast_4(i)+:1] = 1'd0;
					send_data__msg[(11 - sv2v_cast_4(i)) * 19+:19] = 19'h00000;
				end
		end
		recv_opt__rdy = 1'd0;
		all_send_accepted = 1'd0;
		if (recv_opt__val & (recv_opt__msg[142-:7] != __const__OPT_START)) begin
			all_send_accepted = 1'd1;
			begin : sv2v_autoblock_16
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					if ((send_required_vector[sv2v_cast_4(i)] & ~send_accepted[sv2v_cast_4(i)]) & ~send_rdy_vector[sv2v_cast_4(i)])
						all_send_accepted = 1'd0;
			end
			begin : sv2v_autoblock_17
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_inports_at_update_signal; i = i + 1'd1)
					recv_data__rdy[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & all_send_accepted) & recv_required_vector[sv2v_cast_4(i)];
			end
			begin : sv2v_autoblock_18
				reg [31:0] i;
				for (i = 1'd0; i < __const__num_outports_at_update_signal; i = i + 1'd1)
					begin
						send_data__val[11 - sv2v_cast_4(i)+:1] = (&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)];
						if ((&recv_valid_vector & send_required_vector[sv2v_cast_4(i)]) & ~send_accepted[sv2v_cast_4(i)]) begin
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 18-:16] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][18-:16];
							send_data__msg[((11 - sv2v_cast_4(i)) * 19) + 2] = recv_data_msg[in_dir_local[sv2v_cast_4(i)]][2];
						end
					end
			end
			recv_opt__rdy = all_send_accepted & (&recv_valid_or_prologue_allowing_vector);
		end
	end
	always @(*) begin : update_valid_vector
		if (_sv2v_0)
			;
		recv_valid_vector = 12'd0;
		begin : sv2v_autoblock_19
			reg [31:0] i;
			for (i = 1'd0; i < __const__num_outports_at_update_valid_vector; i = i + 1'd1)
				if (in_dir[sv2v_cast_4(i)] > 4'd0)
					recv_valid_vector[sv2v_cast_4(i)] = recv_data_val[in_dir_local[sv2v_cast_4(i)]];
				else
					recv_valid_vector[sv2v_cast_4(i)] = 1'd1;
		end
	end
	always @(posedge clk) begin : update_prologue_counter
		if (reset | clear) begin
			begin : sv2v_autoblock_20
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_21
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= 3'd0;
					end
			end
			send_accepted <= 12'd0;
		end
		else begin
			begin : sv2v_autoblock_22
				reg [31:0] addr;
				for (addr = 1'd0; addr < __const__ctrl_mem_size_at_update_prologue_counter; addr = addr + 1'd1)
					begin : sv2v_autoblock_23
						reg [31:0] i;
						for (i = 1'd0; i < __const__num_inports_at_update_prologue_counter; i = i + 1'd1)
							prologue_counter[sv2v_cast_4(addr)][sv2v_cast_4(i)] <= prologue_counter_next[sv2v_cast_4(addr)][sv2v_cast_4(i)];
					end
			end
			send_accepted <= send_accepted_next;
		end
	end
	assign recv_data_msg[0] = recv_data__msg[209+:19];
	assign recv_data_val[0] = recv_data__val[11+:1];
	assign recv_data_msg[1] = recv_data__msg[190+:19];
	assign recv_data_val[1] = recv_data__val[10+:1];
	assign recv_data_msg[2] = recv_data__msg[171+:19];
	assign recv_data_val[2] = recv_data__val[9+:1];
	assign recv_data_msg[3] = recv_data__msg[152+:19];
	assign recv_data_val[3] = recv_data__val[8+:1];
	assign recv_data_msg[4] = recv_data__msg[133+:19];
	assign recv_data_val[4] = recv_data__val[7+:1];
	assign recv_data_msg[5] = recv_data__msg[114+:19];
	assign recv_data_val[5] = recv_data__val[6+:1];
	assign recv_data_msg[6] = recv_data__msg[95+:19];
	assign recv_data_val[6] = recv_data__val[5+:1];
	assign recv_data_msg[7] = recv_data__msg[76+:19];
	assign recv_data_val[7] = recv_data__val[4+:1];
	assign recv_data_msg[8] = recv_data__msg[57+:19];
	assign recv_data_val[8] = recv_data__val[3+:1];
	assign recv_data_msg[9] = recv_data__msg[38+:19];
	assign recv_data_val[9] = recv_data__val[2+:1];
	assign recv_data_msg[10] = recv_data__msg[19+:19];
	assign recv_data_val[10] = recv_data__val[1+:1];
	assign recv_data_msg[11] = recv_data__msg[0+:19];
	assign recv_data_val[11] = recv_data__val[0+:1];
	assign prologue_count_wire[0][0] = prologue_count_inport[573+:3];
	assign prologue_count_wire[0][1] = prologue_count_inport[570+:3];
	assign prologue_count_wire[0][2] = prologue_count_inport[567+:3];
	assign prologue_count_wire[0][3] = prologue_count_inport[564+:3];
	assign prologue_count_wire[0][4] = prologue_count_inport[561+:3];
	assign prologue_count_wire[0][5] = prologue_count_inport[558+:3];
	assign prologue_count_wire[0][6] = prologue_count_inport[555+:3];
	assign prologue_count_wire[0][7] = prologue_count_inport[552+:3];
	assign prologue_count_wire[0][8] = prologue_count_inport[549+:3];
	assign prologue_count_wire[0][9] = prologue_count_inport[546+:3];
	assign prologue_count_wire[0][10] = prologue_count_inport[543+:3];
	assign prologue_count_wire[0][11] = prologue_count_inport[540+:3];
	assign prologue_count_wire[1][0] = prologue_count_inport[537+:3];
	assign prologue_count_wire[1][1] = prologue_count_inport[534+:3];
	assign prologue_count_wire[1][2] = prologue_count_inport[531+:3];
	assign prologue_count_wire[1][3] = prologue_count_inport[528+:3];
	assign prologue_count_wire[1][4] = prologue_count_inport[525+:3];
	assign prologue_count_wire[1][5] = prologue_count_inport[522+:3];
	assign prologue_count_wire[1][6] = prologue_count_inport[519+:3];
	assign prologue_count_wire[1][7] = prologue_count_inport[516+:3];
	assign prologue_count_wire[1][8] = prologue_count_inport[513+:3];
	assign prologue_count_wire[1][9] = prologue_count_inport[510+:3];
	assign prologue_count_wire[1][10] = prologue_count_inport[507+:3];
	assign prologue_count_wire[1][11] = prologue_count_inport[504+:3];
	assign prologue_count_wire[2][0] = prologue_count_inport[501+:3];
	assign prologue_count_wire[2][1] = prologue_count_inport[498+:3];
	assign prologue_count_wire[2][2] = prologue_count_inport[495+:3];
	assign prologue_count_wire[2][3] = prologue_count_inport[492+:3];
	assign prologue_count_wire[2][4] = prologue_count_inport[489+:3];
	assign prologue_count_wire[2][5] = prologue_count_inport[486+:3];
	assign prologue_count_wire[2][6] = prologue_count_inport[483+:3];
	assign prologue_count_wire[2][7] = prologue_count_inport[480+:3];
	assign prologue_count_wire[2][8] = prologue_count_inport[477+:3];
	assign prologue_count_wire[2][9] = prologue_count_inport[474+:3];
	assign prologue_count_wire[2][10] = prologue_count_inport[471+:3];
	assign prologue_count_wire[2][11] = prologue_count_inport[468+:3];
	assign prologue_count_wire[3][0] = prologue_count_inport[465+:3];
	assign prologue_count_wire[3][1] = prologue_count_inport[462+:3];
	assign prologue_count_wire[3][2] = prologue_count_inport[459+:3];
	assign prologue_count_wire[3][3] = prologue_count_inport[456+:3];
	assign prologue_count_wire[3][4] = prologue_count_inport[453+:3];
	assign prologue_count_wire[3][5] = prologue_count_inport[450+:3];
	assign prologue_count_wire[3][6] = prologue_count_inport[447+:3];
	assign prologue_count_wire[3][7] = prologue_count_inport[444+:3];
	assign prologue_count_wire[3][8] = prologue_count_inport[441+:3];
	assign prologue_count_wire[3][9] = prologue_count_inport[438+:3];
	assign prologue_count_wire[3][10] = prologue_count_inport[435+:3];
	assign prologue_count_wire[3][11] = prologue_count_inport[432+:3];
	assign prologue_count_wire[4][0] = prologue_count_inport[429+:3];
	assign prologue_count_wire[4][1] = prologue_count_inport[426+:3];
	assign prologue_count_wire[4][2] = prologue_count_inport[423+:3];
	assign prologue_count_wire[4][3] = prologue_count_inport[420+:3];
	assign prologue_count_wire[4][4] = prologue_count_inport[417+:3];
	assign prologue_count_wire[4][5] = prologue_count_inport[414+:3];
	assign prologue_count_wire[4][6] = prologue_count_inport[411+:3];
	assign prologue_count_wire[4][7] = prologue_count_inport[408+:3];
	assign prologue_count_wire[4][8] = prologue_count_inport[405+:3];
	assign prologue_count_wire[4][9] = prologue_count_inport[402+:3];
	assign prologue_count_wire[4][10] = prologue_count_inport[399+:3];
	assign prologue_count_wire[4][11] = prologue_count_inport[396+:3];
	assign prologue_count_wire[5][0] = prologue_count_inport[393+:3];
	assign prologue_count_wire[5][1] = prologue_count_inport[390+:3];
	assign prologue_count_wire[5][2] = prologue_count_inport[387+:3];
	assign prologue_count_wire[5][3] = prologue_count_inport[384+:3];
	assign prologue_count_wire[5][4] = prologue_count_inport[381+:3];
	assign prologue_count_wire[5][5] = prologue_count_inport[378+:3];
	assign prologue_count_wire[5][6] = prologue_count_inport[375+:3];
	assign prologue_count_wire[5][7] = prologue_count_inport[372+:3];
	assign prologue_count_wire[5][8] = prologue_count_inport[369+:3];
	assign prologue_count_wire[5][9] = prologue_count_inport[366+:3];
	assign prologue_count_wire[5][10] = prologue_count_inport[363+:3];
	assign prologue_count_wire[5][11] = prologue_count_inport[360+:3];
	assign prologue_count_wire[6][0] = prologue_count_inport[357+:3];
	assign prologue_count_wire[6][1] = prologue_count_inport[354+:3];
	assign prologue_count_wire[6][2] = prologue_count_inport[351+:3];
	assign prologue_count_wire[6][3] = prologue_count_inport[348+:3];
	assign prologue_count_wire[6][4] = prologue_count_inport[345+:3];
	assign prologue_count_wire[6][5] = prologue_count_inport[342+:3];
	assign prologue_count_wire[6][6] = prologue_count_inport[339+:3];
	assign prologue_count_wire[6][7] = prologue_count_inport[336+:3];
	assign prologue_count_wire[6][8] = prologue_count_inport[333+:3];
	assign prologue_count_wire[6][9] = prologue_count_inport[330+:3];
	assign prologue_count_wire[6][10] = prologue_count_inport[327+:3];
	assign prologue_count_wire[6][11] = prologue_count_inport[324+:3];
	assign prologue_count_wire[7][0] = prologue_count_inport[321+:3];
	assign prologue_count_wire[7][1] = prologue_count_inport[318+:3];
	assign prologue_count_wire[7][2] = prologue_count_inport[315+:3];
	assign prologue_count_wire[7][3] = prologue_count_inport[312+:3];
	assign prologue_count_wire[7][4] = prologue_count_inport[309+:3];
	assign prologue_count_wire[7][5] = prologue_count_inport[306+:3];
	assign prologue_count_wire[7][6] = prologue_count_inport[303+:3];
	assign prologue_count_wire[7][7] = prologue_count_inport[300+:3];
	assign prologue_count_wire[7][8] = prologue_count_inport[297+:3];
	assign prologue_count_wire[7][9] = prologue_count_inport[294+:3];
	assign prologue_count_wire[7][10] = prologue_count_inport[291+:3];
	assign prologue_count_wire[7][11] = prologue_count_inport[288+:3];
	assign prologue_count_wire[8][0] = prologue_count_inport[285+:3];
	assign prologue_count_wire[8][1] = prologue_count_inport[282+:3];
	assign prologue_count_wire[8][2] = prologue_count_inport[279+:3];
	assign prologue_count_wire[8][3] = prologue_count_inport[276+:3];
	assign prologue_count_wire[8][4] = prologue_count_inport[273+:3];
	assign prologue_count_wire[8][5] = prologue_count_inport[270+:3];
	assign prologue_count_wire[8][6] = prologue_count_inport[267+:3];
	assign prologue_count_wire[8][7] = prologue_count_inport[264+:3];
	assign prologue_count_wire[8][8] = prologue_count_inport[261+:3];
	assign prologue_count_wire[8][9] = prologue_count_inport[258+:3];
	assign prologue_count_wire[8][10] = prologue_count_inport[255+:3];
	assign prologue_count_wire[8][11] = prologue_count_inport[252+:3];
	assign prologue_count_wire[9][0] = prologue_count_inport[249+:3];
	assign prologue_count_wire[9][1] = prologue_count_inport[246+:3];
	assign prologue_count_wire[9][2] = prologue_count_inport[243+:3];
	assign prologue_count_wire[9][3] = prologue_count_inport[240+:3];
	assign prologue_count_wire[9][4] = prologue_count_inport[237+:3];
	assign prologue_count_wire[9][5] = prologue_count_inport[234+:3];
	assign prologue_count_wire[9][6] = prologue_count_inport[231+:3];
	assign prologue_count_wire[9][7] = prologue_count_inport[228+:3];
	assign prologue_count_wire[9][8] = prologue_count_inport[225+:3];
	assign prologue_count_wire[9][9] = prologue_count_inport[222+:3];
	assign prologue_count_wire[9][10] = prologue_count_inport[219+:3];
	assign prologue_count_wire[9][11] = prologue_count_inport[216+:3];
	assign prologue_count_wire[10][0] = prologue_count_inport[213+:3];
	assign prologue_count_wire[10][1] = prologue_count_inport[210+:3];
	assign prologue_count_wire[10][2] = prologue_count_inport[207+:3];
	assign prologue_count_wire[10][3] = prologue_count_inport[204+:3];
	assign prologue_count_wire[10][4] = prologue_count_inport[201+:3];
	assign prologue_count_wire[10][5] = prologue_count_inport[198+:3];
	assign prologue_count_wire[10][6] = prologue_count_inport[195+:3];
	assign prologue_count_wire[10][7] = prologue_count_inport[192+:3];
	assign prologue_count_wire[10][8] = prologue_count_inport[189+:3];
	assign prologue_count_wire[10][9] = prologue_count_inport[186+:3];
	assign prologue_count_wire[10][10] = prologue_count_inport[183+:3];
	assign prologue_count_wire[10][11] = prologue_count_inport[180+:3];
	assign prologue_count_wire[11][0] = prologue_count_inport[177+:3];
	assign prologue_count_wire[11][1] = prologue_count_inport[174+:3];
	assign prologue_count_wire[11][2] = prologue_count_inport[171+:3];
	assign prologue_count_wire[11][3] = prologue_count_inport[168+:3];
	assign prologue_count_wire[11][4] = prologue_count_inport[165+:3];
	assign prologue_count_wire[11][5] = prologue_count_inport[162+:3];
	assign prologue_count_wire[11][6] = prologue_count_inport[159+:3];
	assign prologue_count_wire[11][7] = prologue_count_inport[156+:3];
	assign prologue_count_wire[11][8] = prologue_count_inport[153+:3];
	assign prologue_count_wire[11][9] = prologue_count_inport[150+:3];
	assign prologue_count_wire[11][10] = prologue_count_inport[147+:3];
	assign prologue_count_wire[11][11] = prologue_count_inport[144+:3];
	assign prologue_count_wire[12][0] = prologue_count_inport[141+:3];
	assign prologue_count_wire[12][1] = prologue_count_inport[138+:3];
	assign prologue_count_wire[12][2] = prologue_count_inport[135+:3];
	assign prologue_count_wire[12][3] = prologue_count_inport[132+:3];
	assign prologue_count_wire[12][4] = prologue_count_inport[129+:3];
	assign prologue_count_wire[12][5] = prologue_count_inport[126+:3];
	assign prologue_count_wire[12][6] = prologue_count_inport[123+:3];
	assign prologue_count_wire[12][7] = prologue_count_inport[120+:3];
	assign prologue_count_wire[12][8] = prologue_count_inport[117+:3];
	assign prologue_count_wire[12][9] = prologue_count_inport[114+:3];
	assign prologue_count_wire[12][10] = prologue_count_inport[111+:3];
	assign prologue_count_wire[12][11] = prologue_count_inport[108+:3];
	assign prologue_count_wire[13][0] = prologue_count_inport[105+:3];
	assign prologue_count_wire[13][1] = prologue_count_inport[102+:3];
	assign prologue_count_wire[13][2] = prologue_count_inport[99+:3];
	assign prologue_count_wire[13][3] = prologue_count_inport[96+:3];
	assign prologue_count_wire[13][4] = prologue_count_inport[93+:3];
	assign prologue_count_wire[13][5] = prologue_count_inport[90+:3];
	assign prologue_count_wire[13][6] = prologue_count_inport[87+:3];
	assign prologue_count_wire[13][7] = prologue_count_inport[84+:3];
	assign prologue_count_wire[13][8] = prologue_count_inport[81+:3];
	assign prologue_count_wire[13][9] = prologue_count_inport[78+:3];
	assign prologue_count_wire[13][10] = prologue_count_inport[75+:3];
	assign prologue_count_wire[13][11] = prologue_count_inport[72+:3];
	assign prologue_count_wire[14][0] = prologue_count_inport[69+:3];
	assign prologue_count_wire[14][1] = prologue_count_inport[66+:3];
	assign prologue_count_wire[14][2] = prologue_count_inport[63+:3];
	assign prologue_count_wire[14][3] = prologue_count_inport[60+:3];
	assign prologue_count_wire[14][4] = prologue_count_inport[57+:3];
	assign prologue_count_wire[14][5] = prologue_count_inport[54+:3];
	assign prologue_count_wire[14][6] = prologue_count_inport[51+:3];
	assign prologue_count_wire[14][7] = prologue_count_inport[48+:3];
	assign prologue_count_wire[14][8] = prologue_count_inport[45+:3];
	assign prologue_count_wire[14][9] = prologue_count_inport[42+:3];
	assign prologue_count_wire[14][10] = prologue_count_inport[39+:3];
	assign prologue_count_wire[14][11] = prologue_count_inport[36+:3];
	assign prologue_count_wire[15][0] = prologue_count_inport[33+:3];
	assign prologue_count_wire[15][1] = prologue_count_inport[30+:3];
	assign prologue_count_wire[15][2] = prologue_count_inport[27+:3];
	assign prologue_count_wire[15][3] = prologue_count_inport[24+:3];
	assign prologue_count_wire[15][4] = prologue_count_inport[21+:3];
	assign prologue_count_wire[15][5] = prologue_count_inport[18+:3];
	assign prologue_count_wire[15][6] = prologue_count_inport[15+:3];
	assign prologue_count_wire[15][7] = prologue_count_inport[12+:3];
	assign prologue_count_wire[15][8] = prologue_count_inport[9+:3];
	assign prologue_count_wire[15][9] = prologue_count_inport[6+:3];
	assign prologue_count_wire[15][10] = prologue_count_inport[3+:3];
	assign prologue_count_wire[15][11] = prologue_count_inport[0+:3];
	initial _sv2v_0 = 0;
endmodule
module RegisterFile__623beae0d94a5e78 (
	clk,
	raddr,
	rdata,
	reset,
	waddr,
	wdata,
	wen
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] raddr;
	output reg [18:0] rdata;
	input wire [0:0] reset;
	input wire [0:0] waddr;
	input wire [18:0] wdata;
	input wire [0:0] wen;
	localparam [0:0] __const__rd_ports_at_up_rf_read = 1'd1;
	localparam [0:0] __const__wr_ports_at_up_rf_write = 1'd1;
	reg [18:0] regs [0:1];
	function automatic [0:0] sv2v_cast_1;
		input reg [0:0] inp;
		sv2v_cast_1 = inp;
	endfunction
	always @(*) begin : up_rf_read
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg [31:0] i;
			for (i = 1'd0; i < __const__rd_ports_at_up_rf_read; i = i + 1'd1)
				rdata[sv2v_cast_1(i) * 19+:19] = regs[raddr[sv2v_cast_1(i)+:1]];
		end
	end
	always @(posedge clk) begin : up_rf_write
		begin : sv2v_autoblock_2
			reg [31:0] i;
			for (i = 1'd0; i < __const__wr_ports_at_up_rf_write; i = i + 1'd1)
				if (wen[sv2v_cast_1(i)+:1])
					regs[waddr[sv2v_cast_1(i)+:1]] <= wdata[sv2v_cast_1(i) * 19+:19];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module NormalQueueDpathRTL__7005ba6d696ad624 (
	clk,
	raddr,
	recv_msg,
	reset,
	send_msg,
	waddr,
	wen
);
	input wire [0:0] clk;
	input wire [0:0] raddr;
	input wire [18:0] recv_msg;
	input wire [0:0] reset;
	output wire [18:0] send_msg;
	input wire [0:0] waddr;
	input wire [0:0] wen;
	wire [0:0] rf__clk;
	wire [0:0] rf__raddr;
	wire [18:0] rf__rdata;
	wire [0:0] rf__reset;
	wire [0:0] rf__waddr;
	wire [18:0] rf__wdata;
	wire [0:0] rf__wen;
	RegisterFile__623beae0d94a5e78 rf(
		.clk(rf__clk),
		.raddr(rf__raddr),
		.rdata(rf__rdata),
		.reset(rf__reset),
		.waddr(rf__waddr),
		.wdata(rf__wdata),
		.wen(rf__wen)
	);
	assign rf__clk = clk;
	assign rf__reset = reset;
	assign rf__raddr[0+:1] = raddr;
	assign send_msg = rf__rdata[0+:19];
	assign rf__wen[0+:1] = wen;
	assign rf__waddr[0+:1] = waddr;
	assign rf__wdata[0+:19] = recv_msg;
endmodule
module NormalQueueRTL__7005ba6d696ad624 (
	clk,
	count,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	output wire [1:0] count;
	input wire [0:0] reset;
	input wire [18:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [18:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] ctrl__clk;
	wire [1:0] ctrl__count;
	wire [0:0] ctrl__raddr;
	wire [0:0] ctrl__recv_rdy;
	wire [0:0] ctrl__recv_val;
	wire [0:0] ctrl__reset;
	wire [0:0] ctrl__send_rdy;
	wire [0:0] ctrl__send_val;
	wire [0:0] ctrl__waddr;
	wire [0:0] ctrl__wen;
	NormalQueueCtrlRTL__num_entries_2 ctrl(
		.clk(ctrl__clk),
		.count(ctrl__count),
		.raddr(ctrl__raddr),
		.recv_rdy(ctrl__recv_rdy),
		.recv_val(ctrl__recv_val),
		.reset(ctrl__reset),
		.send_rdy(ctrl__send_rdy),
		.send_val(ctrl__send_val),
		.waddr(ctrl__waddr),
		.wen(ctrl__wen)
	);
	wire [0:0] dpath__clk;
	wire [0:0] dpath__raddr;
	wire [18:0] dpath__recv_msg;
	wire [0:0] dpath__reset;
	wire [18:0] dpath__send_msg;
	wire [0:0] dpath__waddr;
	wire [0:0] dpath__wen;
	NormalQueueDpathRTL__7005ba6d696ad624 dpath(
		.clk(dpath__clk),
		.raddr(dpath__raddr),
		.recv_msg(dpath__recv_msg),
		.reset(dpath__reset),
		.send_msg(dpath__send_msg),
		.waddr(dpath__waddr),
		.wen(dpath__wen)
	);
	assign ctrl__clk = clk;
	assign ctrl__reset = reset;
	assign dpath__clk = clk;
	assign dpath__reset = reset;
	assign dpath__wen = ctrl__wen;
	assign dpath__waddr = ctrl__waddr;
	assign dpath__raddr = ctrl__raddr;
	assign ctrl__recv_val = recv__val;
	assign recv__rdy = ctrl__recv_rdy;
	assign dpath__recv_msg = recv__msg;
	assign send__val = ctrl__send_val;
	assign ctrl__send_rdy = send__rdy;
	assign send__msg = dpath__send_msg;
	assign count = ctrl__count;
endmodule
module ChannelRTL__9bee7e9a6d716599 (
	clk,
	reset,
	recv__msg,
	recv__rdy,
	recv__val,
	send__msg,
	send__rdy,
	send__val
);
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [18:0] recv__msg;
	output wire [0:0] recv__rdy;
	input wire [0:0] recv__val;
	output wire [18:0] send__msg;
	input wire [0:0] send__rdy;
	output wire [0:0] send__val;
	wire [0:0] queues__clk [0:0];
	wire [1:0] queues__count [0:0];
	wire [0:0] queues__reset [0:0];
	wire [18:0] queues__recv__msg [0:0];
	wire [0:0] queues__recv__rdy [0:0];
	wire [0:0] queues__recv__val [0:0];
	wire [18:0] queues__send__msg [0:0];
	wire [0:0] queues__send__rdy [0:0];
	wire [0:0] queues__send__val [0:0];
	NormalQueueRTL__7005ba6d696ad624 queues__0(
		.clk(queues__clk[0]),
		.count(queues__count[0]),
		.reset(queues__reset[0]),
		.recv__msg(queues__recv__msg[0]),
		.recv__rdy(queues__recv__rdy[0]),
		.recv__val(queues__recv__val[0]),
		.send__msg(queues__send__msg[0]),
		.send__rdy(queues__send__rdy[0]),
		.send__val(queues__send__val[0])
	);
	assign queues__clk[0] = clk;
	assign queues__reset[0] = reset;
	assign queues__recv__msg[0] = recv__msg;
	assign recv__rdy = queues__recv__rdy[0];
	assign queues__recv__val[0] = recv__val;
	assign send__msg = queues__send__msg[0];
	assign queues__send__rdy[0] = send__rdy;
	assign send__val = queues__send__val[0];
endmodule
module LinkOrRTL__1892d6ae310fbafd (
	clk,
	reset,
	recv_fu__msg,
	recv_fu__rdy,
	recv_fu__val,
	recv_xbar__msg,
	recv_xbar__rdy,
	recv_xbar__val,
	send__msg,
	send__rdy,
	send__val
);
	reg _sv2v_0;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [18:0] recv_fu__msg;
	output reg [0:0] recv_fu__rdy;
	input wire [0:0] recv_fu__val;
	input wire [18:0] recv_xbar__msg;
	output reg [0:0] recv_xbar__rdy;
	input wire [0:0] recv_xbar__val;
	output reg [18:0] send__msg;
	input wire [0:0] send__rdy;
	output reg [0:0] send__val;
	always @(*) begin : process
		if (_sv2v_0)
			;
		send__msg = 19'h00000;
		send__msg[2] = recv_fu__msg[2] | recv_xbar__msg[2];
		send__msg[18-:16] = recv_xbar__msg[18-:16] | recv_fu__msg[18-:16];
		send__val = recv_fu__val | recv_xbar__val;
		recv_fu__rdy = send__rdy;
		recv_xbar__rdy = send__rdy;
	end
	initial _sv2v_0 = 0;
endmodule
module TileMultiTemplateRTL__7e255c8d70ec18fb (
	cgra_id,
	clk,
	reset,
	tile_id,
	from_mem_rdata__msg,
	from_mem_rdata__rdy,
	from_mem_rdata__val,
	recv_data__msg,
	recv_data__rdy,
	recv_data__val,
	recv_from_controller_pkt__msg,
	recv_from_controller_pkt__rdy,
	recv_from_controller_pkt__val,
	send_data__msg,
	send_data__rdy,
	send_data__val,
	send_to_controller_pkt__msg,
	send_to_controller_pkt__rdy,
	send_to_controller_pkt__val,
	to_mem_raddr__msg,
	to_mem_raddr__rdy,
	to_mem_raddr__val,
	to_mem_waddr__msg,
	to_mem_waddr__rdy,
	to_mem_waddr__val,
	to_mem_wdata__msg,
	to_mem_wdata__rdy,
	to_mem_wdata__val
);
	reg _sv2v_0;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [4:0] tile_id;
	input wire [18:0] from_mem_rdata__msg;
	output wire [0:0] from_mem_rdata__rdy;
	input wire [0:0] from_mem_rdata__val;
	input wire [151:0] recv_data__msg;
	output wire [7:0] recv_data__rdy;
	input wire [7:0] recv_data__val;
	input wire [204:0] recv_from_controller_pkt__msg;
	output reg [0:0] recv_from_controller_pkt__rdy;
	input wire [0:0] recv_from_controller_pkt__val;
	output wire [151:0] send_data__msg;
	input wire [7:0] send_data__rdy;
	output wire [7:0] send_data__val;
	output reg [204:0] send_to_controller_pkt__msg;
	input wire [0:0] send_to_controller_pkt__rdy;
	output reg [0:0] send_to_controller_pkt__val;
	output wire [7:0] to_mem_raddr__msg;
	input wire [0:0] to_mem_raddr__rdy;
	output wire [0:0] to_mem_raddr__val;
	output wire [7:0] to_mem_waddr__msg;
	input wire [0:0] to_mem_waddr__rdy;
	output wire [0:0] to_mem_waddr__val;
	output wire [18:0] to_mem_wdata__msg;
	input wire [0:0] to_mem_wdata__rdy;
	output wire [0:0] to_mem_wdata__val;
	localparam [1:0] __const__CMD_CONFIG = 2'd3;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU = 3'd4;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR = 3'd5;
	localparam [2:0] __const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR = 3'd6;
	localparam [2:0] __const__CMD_CONFIG_TOTAL_CTRL_COUNT = 3'd7;
	localparam [3:0] __const__CMD_CONFIG_COUNT_PER_ITER = 4'd8;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_ADD_RESPONSE = 5'd20;
	localparam [4:0] __const__CMD_GLOBAL_REDUCE_MUL_RESPONSE = 5'd21;
	localparam [0:0] __const__CMD_LAUNCH = 1'd0;
	localparam [4:0] __const__CMD_CONFIG_LOOP_LOWER = 5'd28;
	localparam [4:0] __const__CMD_CONFIG_LOOP_UPPER = 5'd29;
	localparam [4:0] __const__CMD_CONFIG_LOOP_STEP = 5'd30;
	localparam [3:0] __const__CMD_CONST = 4'd13;
	reg [0:0] element_done;
	reg [0:0] fu_crossbar_done;
	reg [0:0] routing_crossbar_done;
	wire [0:0] const_mem__clear;
	wire [0:0] const_mem__clk;
	reg [0:0] const_mem__ctrl_proceed;
	wire [0:0] const_mem__reset;
	reg [18:0] const_mem__recv_const__msg;
	wire [0:0] const_mem__recv_const__rdy;
	reg [0:0] const_mem__recv_const__val;
	wire [18:0] const_mem__send_const__msg;
	wire [0:0] const_mem__send_const__rdy;
	wire [0:0] const_mem__send_const__val;
	ConstQueueDynamicRTL__74d089d6856f632e const_mem(
		.clear(const_mem__clear),
		.clk(const_mem__clk),
		.ctrl_proceed(const_mem__ctrl_proceed),
		.reset(const_mem__reset),
		.recv_const__msg(const_mem__recv_const__msg),
		.recv_const__rdy(const_mem__recv_const__rdy),
		.recv_const__val(const_mem__recv_const__val),
		.send_const__msg(const_mem__send_const__msg),
		.send_const__rdy(const_mem__send_const__rdy),
		.send_const__val(const_mem__send_const__val)
	);
	wire [0:0] ctrl_mem__cgra_id;
	wire [0:0] ctrl_mem__clk;
	wire [3:0] ctrl_mem__ctrl_addr_outport;
	wire [2:0] ctrl_mem__prologue_count_outport_fu;
	wire [95:0] ctrl_mem__prologue_count_outport_fu_crossbar;
	wire [575:0] ctrl_mem__prologue_count_outport_routing_crossbar;
	wire [0:0] ctrl_mem__reset;
	wire [4:0] ctrl_mem__tile_id;
	wire [179:0] ctrl_mem__recv_from_element__msg;
	wire [0:0] ctrl_mem__recv_from_element__rdy;
	wire [0:0] ctrl_mem__recv_from_element__val;
	reg [204:0] ctrl_mem__recv_pkt_from_controller__msg;
	wire [0:0] ctrl_mem__recv_pkt_from_controller__rdy;
	reg [0:0] ctrl_mem__recv_pkt_from_controller__val;
	wire [142:0] ctrl_mem__send_ctrl__msg;
	reg [0:0] ctrl_mem__send_ctrl__rdy;
	wire [0:0] ctrl_mem__send_ctrl__val;
	wire [204:0] ctrl_mem__send_pkt_to_controller__msg;
	reg [0:0] ctrl_mem__send_pkt_to_controller__rdy;
	wire [0:0] ctrl_mem__send_pkt_to_controller__val;
	wire [179:0] ctrl_mem__send_to_element__msg;
	wire [0:0] ctrl_mem__send_to_element__rdy;
	wire [0:0] ctrl_mem__send_to_element__val;
	CtrlMemDynamicRTL__8a2d65fb454003f3 ctrl_mem(
		.cgra_id(ctrl_mem__cgra_id),
		.clk(ctrl_mem__clk),
		.ctrl_addr_outport(ctrl_mem__ctrl_addr_outport),
		.prologue_count_outport_fu(ctrl_mem__prologue_count_outport_fu),
		.prologue_count_outport_fu_crossbar(ctrl_mem__prologue_count_outport_fu_crossbar),
		.prologue_count_outport_routing_crossbar(ctrl_mem__prologue_count_outport_routing_crossbar),
		.reset(ctrl_mem__reset),
		.tile_id(ctrl_mem__tile_id),
		.recv_from_element__msg(ctrl_mem__recv_from_element__msg),
		.recv_from_element__rdy(ctrl_mem__recv_from_element__rdy),
		.recv_from_element__val(ctrl_mem__recv_from_element__val),
		.recv_pkt_from_controller__msg(ctrl_mem__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(ctrl_mem__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(ctrl_mem__recv_pkt_from_controller__val),
		.send_ctrl__msg(ctrl_mem__send_ctrl__msg),
		.send_ctrl__rdy(ctrl_mem__send_ctrl__rdy),
		.send_ctrl__val(ctrl_mem__send_ctrl__val),
		.send_pkt_to_controller__msg(ctrl_mem__send_pkt_to_controller__msg),
		.send_pkt_to_controller__rdy(ctrl_mem__send_pkt_to_controller__rdy),
		.send_pkt_to_controller__val(ctrl_mem__send_pkt_to_controller__val),
		.send_to_element__msg(ctrl_mem__send_to_element__msg),
		.send_to_element__rdy(ctrl_mem__send_to_element__rdy),
		.send_to_element__val(ctrl_mem__send_to_element__val)
	);
	wire [14:0] element__clear;
	wire [0:0] element__clk;
	wire [3:0] element__ctrl_addr_inport;
	wire [2:0] element__prologue_count_inport;
	wire [0:0] element__reset;
	wire [4:0] element__tile_id;
	wire [284:0] element__from_mem_rdata__msg;
	wire [14:0] element__from_mem_rdata__rdy;
	wire [14:0] element__from_mem_rdata__val;
	wire [18:0] element__recv_const__msg;
	wire [0:0] element__recv_const__rdy;
	wire [0:0] element__recv_const__val;
	wire [179:0] element__recv_from_ctrl_mem__msg;
	wire [0:0] element__recv_from_ctrl_mem__rdy;
	wire [0:0] element__recv_from_ctrl_mem__val;
	wire [75:0] element__recv_in__msg;
	wire [3:0] element__recv_in__rdy;
	wire [3:0] element__recv_in__val;
	reg [142:0] element__recv_opt__msg;
	wire [0:0] element__recv_opt__rdy;
	reg [0:0] element__recv_opt__val;
	wire [204:0] element__recv_pkt_from_controller__msg;
	wire [0:0] element__recv_pkt_from_controller__rdy;
	wire [0:0] element__recv_pkt_from_controller__val;
	wire [37:0] element__send_out__msg;
	wire [1:0] element__send_out__rdy;
	wire [1:0] element__send_out__val;
	wire [179:0] element__send_to_ctrl_mem__msg;
	wire [0:0] element__send_to_ctrl_mem__rdy;
	wire [0:0] element__send_to_ctrl_mem__val;
	wire [119:0] element__to_mem_raddr__msg;
	wire [14:0] element__to_mem_raddr__rdy;
	wire [14:0] element__to_mem_raddr__val;
	wire [119:0] element__to_mem_waddr__msg;
	wire [14:0] element__to_mem_waddr__rdy;
	wire [14:0] element__to_mem_waddr__val;
	wire [284:0] element__to_mem_wdata__msg;
	wire [14:0] element__to_mem_wdata__rdy;
	wire [14:0] element__to_mem_wdata__val;
	MultiTemplateRTL__e2562c566908f837 element(
		.clear(element__clear),
		.clk(element__clk),
		.ctrl_addr_inport(element__ctrl_addr_inport),
		.prologue_count_inport(element__prologue_count_inport),
		.reset(element__reset),
		.tile_id(element__tile_id),
		.from_mem_rdata__msg(element__from_mem_rdata__msg),
		.from_mem_rdata__rdy(element__from_mem_rdata__rdy),
		.from_mem_rdata__val(element__from_mem_rdata__val),
		.recv_const__msg(element__recv_const__msg),
		.recv_const__rdy(element__recv_const__rdy),
		.recv_const__val(element__recv_const__val),
		.recv_from_ctrl_mem__msg(element__recv_from_ctrl_mem__msg),
		.recv_from_ctrl_mem__rdy(element__recv_from_ctrl_mem__rdy),
		.recv_from_ctrl_mem__val(element__recv_from_ctrl_mem__val),
		.recv_in__msg(element__recv_in__msg),
		.recv_in__rdy(element__recv_in__rdy),
		.recv_in__val(element__recv_in__val),
		.recv_opt__msg(element__recv_opt__msg),
		.recv_opt__rdy(element__recv_opt__rdy),
		.recv_opt__val(element__recv_opt__val),
		.recv_pkt_from_controller__msg(element__recv_pkt_from_controller__msg),
		.recv_pkt_from_controller__rdy(element__recv_pkt_from_controller__rdy),
		.recv_pkt_from_controller__val(element__recv_pkt_from_controller__val),
		.send_out__msg(element__send_out__msg),
		.send_out__rdy(element__send_out__rdy),
		.send_out__val(element__send_out__val),
		.send_to_ctrl_mem__msg(element__send_to_ctrl_mem__msg),
		.send_to_ctrl_mem__rdy(element__send_to_ctrl_mem__rdy),
		.send_to_ctrl_mem__val(element__send_to_ctrl_mem__val),
		.to_mem_raddr__msg(element__to_mem_raddr__msg),
		.to_mem_raddr__rdy(element__to_mem_raddr__rdy),
		.to_mem_raddr__val(element__to_mem_raddr__val),
		.to_mem_waddr__msg(element__to_mem_waddr__msg),
		.to_mem_waddr__rdy(element__to_mem_waddr__rdy),
		.to_mem_waddr__val(element__to_mem_waddr__val),
		.to_mem_wdata__msg(element__to_mem_wdata__msg),
		.to_mem_wdata__rdy(element__to_mem_wdata__rdy),
		.to_mem_wdata__val(element__to_mem_wdata__val)
	);
	wire [0:0] fu_crossbar__cgra_id;
	wire [0:0] fu_crossbar__clear;
	wire [0:0] fu_crossbar__clk;
	reg [0:0] fu_crossbar__compute_done;
	wire [0:0] fu_crossbar__crossbar_id;
	wire [23:0] fu_crossbar__crossbar_outport;
	wire [3:0] fu_crossbar__ctrl_addr_inport;
	wire [95:0] fu_crossbar__prologue_count_inport;
	wire [0:0] fu_crossbar__reset;
	wire [4:0] fu_crossbar__tile_id;
	wire [37:0] fu_crossbar__recv_data__msg;
	wire [1:0] fu_crossbar__recv_data__rdy;
	wire [1:0] fu_crossbar__recv_data__val;
	reg [142:0] fu_crossbar__recv_opt__msg;
	wire [0:0] fu_crossbar__recv_opt__rdy;
	reg [0:0] fu_crossbar__recv_opt__val;
	wire [227:0] fu_crossbar__send_data__msg;
	wire [11:0] fu_crossbar__send_data__rdy;
	wire [11:0] fu_crossbar__send_data__val;
	CrossbarRTL__115b6fc3183e8f59 fu_crossbar(
		.cgra_id(fu_crossbar__cgra_id),
		.clear(fu_crossbar__clear),
		.clk(fu_crossbar__clk),
		.compute_done(fu_crossbar__compute_done),
		.crossbar_id(fu_crossbar__crossbar_id),
		.crossbar_outport(fu_crossbar__crossbar_outport),
		.ctrl_addr_inport(fu_crossbar__ctrl_addr_inport),
		.prologue_count_inport(fu_crossbar__prologue_count_inport),
		.reset(fu_crossbar__reset),
		.tile_id(fu_crossbar__tile_id),
		.recv_data__msg(fu_crossbar__recv_data__msg),
		.recv_data__rdy(fu_crossbar__recv_data__rdy),
		.recv_data__val(fu_crossbar__recv_data__val),
		.recv_opt__msg(fu_crossbar__recv_opt__msg),
		.recv_opt__rdy(fu_crossbar__recv_opt__rdy),
		.recv_opt__val(fu_crossbar__recv_opt__val),
		.send_data__msg(fu_crossbar__send_data__msg),
		.send_data__rdy(fu_crossbar__send_data__rdy),
		.send_data__val(fu_crossbar__send_data__val)
	);
	wire [0:0] register_cluster__clk;
	wire [142:0] register_cluster__inport_opt;
	wire [0:0] register_cluster__reset;
	wire [75:0] register_cluster__recv_data_from_const__msg;
	wire [3:0] register_cluster__recv_data_from_const__rdy;
	wire [3:0] register_cluster__recv_data_from_const__val;
	wire [75:0] register_cluster__recv_data_from_fu_crossbar__msg;
	wire [3:0] register_cluster__recv_data_from_fu_crossbar__rdy;
	wire [3:0] register_cluster__recv_data_from_fu_crossbar__val;
	wire [75:0] register_cluster__recv_data_from_routing_crossbar__msg;
	wire [3:0] register_cluster__recv_data_from_routing_crossbar__rdy;
	wire [3:0] register_cluster__recv_data_from_routing_crossbar__val;
	wire [75:0] register_cluster__send_data_to_fu__msg;
	wire [3:0] register_cluster__send_data_to_fu__rdy;
	wire [3:0] register_cluster__send_data_to_fu__val;
	wire [75:0] register_cluster__send_data_to_routing_crossbar__msg;
	wire [3:0] register_cluster__send_data_to_routing_crossbar__rdy;
	wire [3:0] register_cluster__send_data_to_routing_crossbar__val;
	RegisterClusterRTL__8e4daa051299f03b register_cluster(
		.clk(register_cluster__clk),
		.inport_opt(register_cluster__inport_opt),
		.reset(register_cluster__reset),
		.recv_data_from_const__msg(register_cluster__recv_data_from_const__msg),
		.recv_data_from_const__rdy(register_cluster__recv_data_from_const__rdy),
		.recv_data_from_const__val(register_cluster__recv_data_from_const__val),
		.recv_data_from_fu_crossbar__msg(register_cluster__recv_data_from_fu_crossbar__msg),
		.recv_data_from_fu_crossbar__rdy(register_cluster__recv_data_from_fu_crossbar__rdy),
		.recv_data_from_fu_crossbar__val(register_cluster__recv_data_from_fu_crossbar__val),
		.recv_data_from_routing_crossbar__msg(register_cluster__recv_data_from_routing_crossbar__msg),
		.recv_data_from_routing_crossbar__rdy(register_cluster__recv_data_from_routing_crossbar__rdy),
		.recv_data_from_routing_crossbar__val(register_cluster__recv_data_from_routing_crossbar__val),
		.send_data_to_fu__msg(register_cluster__send_data_to_fu__msg),
		.send_data_to_fu__rdy(register_cluster__send_data_to_fu__rdy),
		.send_data_to_fu__val(register_cluster__send_data_to_fu__val),
		.send_data_to_routing_crossbar__msg(register_cluster__send_data_to_routing_crossbar__msg),
		.send_data_to_routing_crossbar__rdy(register_cluster__send_data_to_routing_crossbar__rdy),
		.send_data_to_routing_crossbar__val(register_cluster__send_data_to_routing_crossbar__val)
	);
	wire [0:0] routing_crossbar__cgra_id;
	wire [0:0] routing_crossbar__clear;
	wire [0:0] routing_crossbar__clk;
	reg [0:0] routing_crossbar__compute_done;
	wire [0:0] routing_crossbar__crossbar_id;
	wire [47:0] routing_crossbar__crossbar_outport;
	wire [3:0] routing_crossbar__ctrl_addr_inport;
	wire [575:0] routing_crossbar__prologue_count_inport;
	wire [0:0] routing_crossbar__reset;
	wire [4:0] routing_crossbar__tile_id;
	wire [227:0] routing_crossbar__recv_data__msg;
	wire [11:0] routing_crossbar__recv_data__rdy;
	wire [11:0] routing_crossbar__recv_data__val;
	reg [142:0] routing_crossbar__recv_opt__msg;
	wire [0:0] routing_crossbar__recv_opt__rdy;
	reg [0:0] routing_crossbar__recv_opt__val;
	wire [227:0] routing_crossbar__send_data__msg;
	wire [11:0] routing_crossbar__send_data__rdy;
	wire [11:0] routing_crossbar__send_data__val;
	CrossbarRTL__e0c19995a0db79d1 routing_crossbar(
		.cgra_id(routing_crossbar__cgra_id),
		.clear(routing_crossbar__clear),
		.clk(routing_crossbar__clk),
		.compute_done(routing_crossbar__compute_done),
		.crossbar_id(routing_crossbar__crossbar_id),
		.crossbar_outport(routing_crossbar__crossbar_outport),
		.ctrl_addr_inport(routing_crossbar__ctrl_addr_inport),
		.prologue_count_inport(routing_crossbar__prologue_count_inport),
		.reset(routing_crossbar__reset),
		.tile_id(routing_crossbar__tile_id),
		.recv_data__msg(routing_crossbar__recv_data__msg),
		.recv_data__rdy(routing_crossbar__recv_data__rdy),
		.recv_data__val(routing_crossbar__recv_data__val),
		.recv_opt__msg(routing_crossbar__recv_opt__msg),
		.recv_opt__rdy(routing_crossbar__recv_opt__rdy),
		.recv_opt__val(routing_crossbar__recv_opt__val),
		.send_data__msg(routing_crossbar__send_data__msg),
		.send_data__rdy(routing_crossbar__send_data__rdy),
		.send_data__val(routing_crossbar__send_data__val)
	);
	wire [0:0] tile_in_channel__clk [0:7];
	wire [0:0] tile_in_channel__reset [0:7];
	wire [18:0] tile_in_channel__recv__msg [0:7];
	wire [0:0] tile_in_channel__recv__rdy [0:7];
	wire [0:0] tile_in_channel__recv__val [0:7];
	wire [18:0] tile_in_channel__send__msg [0:7];
	wire [0:0] tile_in_channel__send__rdy [0:7];
	wire [0:0] tile_in_channel__send__val [0:7];
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__0(
		.clk(tile_in_channel__clk[0]),
		.reset(tile_in_channel__reset[0]),
		.recv__msg(tile_in_channel__recv__msg[0]),
		.recv__rdy(tile_in_channel__recv__rdy[0]),
		.recv__val(tile_in_channel__recv__val[0]),
		.send__msg(tile_in_channel__send__msg[0]),
		.send__rdy(tile_in_channel__send__rdy[0]),
		.send__val(tile_in_channel__send__val[0])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__1(
		.clk(tile_in_channel__clk[1]),
		.reset(tile_in_channel__reset[1]),
		.recv__msg(tile_in_channel__recv__msg[1]),
		.recv__rdy(tile_in_channel__recv__rdy[1]),
		.recv__val(tile_in_channel__recv__val[1]),
		.send__msg(tile_in_channel__send__msg[1]),
		.send__rdy(tile_in_channel__send__rdy[1]),
		.send__val(tile_in_channel__send__val[1])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__2(
		.clk(tile_in_channel__clk[2]),
		.reset(tile_in_channel__reset[2]),
		.recv__msg(tile_in_channel__recv__msg[2]),
		.recv__rdy(tile_in_channel__recv__rdy[2]),
		.recv__val(tile_in_channel__recv__val[2]),
		.send__msg(tile_in_channel__send__msg[2]),
		.send__rdy(tile_in_channel__send__rdy[2]),
		.send__val(tile_in_channel__send__val[2])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__3(
		.clk(tile_in_channel__clk[3]),
		.reset(tile_in_channel__reset[3]),
		.recv__msg(tile_in_channel__recv__msg[3]),
		.recv__rdy(tile_in_channel__recv__rdy[3]),
		.recv__val(tile_in_channel__recv__val[3]),
		.send__msg(tile_in_channel__send__msg[3]),
		.send__rdy(tile_in_channel__send__rdy[3]),
		.send__val(tile_in_channel__send__val[3])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__4(
		.clk(tile_in_channel__clk[4]),
		.reset(tile_in_channel__reset[4]),
		.recv__msg(tile_in_channel__recv__msg[4]),
		.recv__rdy(tile_in_channel__recv__rdy[4]),
		.recv__val(tile_in_channel__recv__val[4]),
		.send__msg(tile_in_channel__send__msg[4]),
		.send__rdy(tile_in_channel__send__rdy[4]),
		.send__val(tile_in_channel__send__val[4])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__5(
		.clk(tile_in_channel__clk[5]),
		.reset(tile_in_channel__reset[5]),
		.recv__msg(tile_in_channel__recv__msg[5]),
		.recv__rdy(tile_in_channel__recv__rdy[5]),
		.recv__val(tile_in_channel__recv__val[5]),
		.send__msg(tile_in_channel__send__msg[5]),
		.send__rdy(tile_in_channel__send__rdy[5]),
		.send__val(tile_in_channel__send__val[5])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__6(
		.clk(tile_in_channel__clk[6]),
		.reset(tile_in_channel__reset[6]),
		.recv__msg(tile_in_channel__recv__msg[6]),
		.recv__rdy(tile_in_channel__recv__rdy[6]),
		.recv__val(tile_in_channel__recv__val[6]),
		.send__msg(tile_in_channel__send__msg[6]),
		.send__rdy(tile_in_channel__send__rdy[6]),
		.send__val(tile_in_channel__send__val[6])
	);
	ChannelRTL__9bee7e9a6d716599 tile_in_channel__7(
		.clk(tile_in_channel__clk[7]),
		.reset(tile_in_channel__reset[7]),
		.recv__msg(tile_in_channel__recv__msg[7]),
		.recv__rdy(tile_in_channel__recv__rdy[7]),
		.recv__val(tile_in_channel__recv__val[7]),
		.send__msg(tile_in_channel__send__msg[7]),
		.send__rdy(tile_in_channel__send__rdy[7]),
		.send__val(tile_in_channel__send__val[7])
	);
	wire [0:0] tile_out_or_link__clk [0:7];
	wire [0:0] tile_out_or_link__reset [0:7];
	wire [18:0] tile_out_or_link__recv_fu__msg [0:7];
	wire [0:0] tile_out_or_link__recv_fu__rdy [0:7];
	wire [0:0] tile_out_or_link__recv_fu__val [0:7];
	wire [18:0] tile_out_or_link__recv_xbar__msg [0:7];
	wire [0:0] tile_out_or_link__recv_xbar__rdy [0:7];
	wire [0:0] tile_out_or_link__recv_xbar__val [0:7];
	wire [18:0] tile_out_or_link__send__msg [0:7];
	wire [0:0] tile_out_or_link__send__rdy [0:7];
	wire [0:0] tile_out_or_link__send__val [0:7];
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__0(
		.clk(tile_out_or_link__clk[0]),
		.reset(tile_out_or_link__reset[0]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[0]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[0]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[0]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[0]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[0]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[0]),
		.send__msg(tile_out_or_link__send__msg[0]),
		.send__rdy(tile_out_or_link__send__rdy[0]),
		.send__val(tile_out_or_link__send__val[0])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__1(
		.clk(tile_out_or_link__clk[1]),
		.reset(tile_out_or_link__reset[1]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[1]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[1]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[1]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[1]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[1]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[1]),
		.send__msg(tile_out_or_link__send__msg[1]),
		.send__rdy(tile_out_or_link__send__rdy[1]),
		.send__val(tile_out_or_link__send__val[1])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__2(
		.clk(tile_out_or_link__clk[2]),
		.reset(tile_out_or_link__reset[2]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[2]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[2]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[2]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[2]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[2]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[2]),
		.send__msg(tile_out_or_link__send__msg[2]),
		.send__rdy(tile_out_or_link__send__rdy[2]),
		.send__val(tile_out_or_link__send__val[2])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__3(
		.clk(tile_out_or_link__clk[3]),
		.reset(tile_out_or_link__reset[3]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[3]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[3]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[3]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[3]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[3]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[3]),
		.send__msg(tile_out_or_link__send__msg[3]),
		.send__rdy(tile_out_or_link__send__rdy[3]),
		.send__val(tile_out_or_link__send__val[3])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__4(
		.clk(tile_out_or_link__clk[4]),
		.reset(tile_out_or_link__reset[4]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[4]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[4]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[4]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[4]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[4]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[4]),
		.send__msg(tile_out_or_link__send__msg[4]),
		.send__rdy(tile_out_or_link__send__rdy[4]),
		.send__val(tile_out_or_link__send__val[4])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__5(
		.clk(tile_out_or_link__clk[5]),
		.reset(tile_out_or_link__reset[5]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[5]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[5]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[5]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[5]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[5]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[5]),
		.send__msg(tile_out_or_link__send__msg[5]),
		.send__rdy(tile_out_or_link__send__rdy[5]),
		.send__val(tile_out_or_link__send__val[5])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__6(
		.clk(tile_out_or_link__clk[6]),
		.reset(tile_out_or_link__reset[6]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[6]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[6]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[6]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[6]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[6]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[6]),
		.send__msg(tile_out_or_link__send__msg[6]),
		.send__rdy(tile_out_or_link__send__rdy[6]),
		.send__val(tile_out_or_link__send__val[6])
	);
	LinkOrRTL__1892d6ae310fbafd tile_out_or_link__7(
		.clk(tile_out_or_link__clk[7]),
		.reset(tile_out_or_link__reset[7]),
		.recv_fu__msg(tile_out_or_link__recv_fu__msg[7]),
		.recv_fu__rdy(tile_out_or_link__recv_fu__rdy[7]),
		.recv_fu__val(tile_out_or_link__recv_fu__val[7]),
		.recv_xbar__msg(tile_out_or_link__recv_xbar__msg[7]),
		.recv_xbar__rdy(tile_out_or_link__recv_xbar__rdy[7]),
		.recv_xbar__val(tile_out_or_link__recv_xbar__val[7]),
		.send__msg(tile_out_or_link__send__msg[7]),
		.send__rdy(tile_out_or_link__send__rdy[7]),
		.send__val(tile_out_or_link__send__val[7])
	);
	function automatic [5:0] sv2v_cast_6;
		input reg [5:0] inp;
		sv2v_cast_6 = inp;
	endfunction
	always @(*) begin : feed_pkt
		if (_sv2v_0)
			;
		ctrl_mem__recv_pkt_from_controller__msg = 205'h0000000000000000000000000000000000000000000000000000;
		const_mem__recv_const__msg = 19'h00000;
		ctrl_mem__recv_pkt_from_controller__val = 1'd0;
		const_mem__recv_const__val = 1'd0;
		recv_from_controller_pkt__rdy = 1'd0;
		if (recv_from_controller_pkt__val & ((((((((((((recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG)) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_FU_CROSSBAR))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_PROLOGUE_ROUTING_CROSSBAR))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_TOTAL_CTRL_COUNT))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_COUNT_PER_ITER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_ADD_RESPONSE))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_GLOBAL_REDUCE_MUL_RESPONSE))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_LAUNCH))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_LOWER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_UPPER))) | (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONFIG_LOOP_STEP)))) begin
			ctrl_mem__recv_pkt_from_controller__val = 1'd1;
			ctrl_mem__recv_pkt_from_controller__msg = recv_from_controller_pkt__msg;
			recv_from_controller_pkt__rdy = ctrl_mem__recv_pkt_from_controller__rdy;
		end
		else if (recv_from_controller_pkt__val & (recv_from_controller_pkt__msg[179-:6] == sv2v_cast_6(__const__CMD_CONST))) begin
			const_mem__recv_const__val = 1'd1;
			const_mem__recv_const__msg = recv_from_controller_pkt__msg[173-:19];
			recv_from_controller_pkt__rdy = const_mem__recv_const__rdy;
		end
	end
	always @(*) begin : notify_const_mem
		if (_sv2v_0)
			;
		const_mem__ctrl_proceed = ctrl_mem__send_ctrl__rdy & ctrl_mem__send_ctrl__val;
	end
	always @(*) begin : notify_crossbars_compute_status
		if (_sv2v_0)
			;
		routing_crossbar__compute_done = element_done;
		fu_crossbar__compute_done = element_done;
	end
	always @(*) begin : update_opt
		if (_sv2v_0)
			;
		element__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		routing_crossbar__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		fu_crossbar__recv_opt__msg = ctrl_mem__send_ctrl__msg;
		element__recv_opt__val = ctrl_mem__send_ctrl__val & ~element_done;
		routing_crossbar__recv_opt__val = ctrl_mem__send_ctrl__val & ~routing_crossbar_done;
		fu_crossbar__recv_opt__val = ctrl_mem__send_ctrl__val & ~fu_crossbar_done;
		ctrl_mem__send_ctrl__rdy = ((element__recv_opt__rdy | element_done) & (routing_crossbar__recv_opt__rdy | routing_crossbar_done)) & (fu_crossbar__recv_opt__rdy | fu_crossbar_done);
	end
	always @(*) begin : update_send_out_signal
		if (_sv2v_0)
			;
		send_to_controller_pkt__val = 1'd0;
		send_to_controller_pkt__msg = 205'h0000000000000000000000000000000000000000000000000000;
		if (ctrl_mem__send_pkt_to_controller__val) begin
			send_to_controller_pkt__val = 1'd1;
			send_to_controller_pkt__msg = ctrl_mem__send_pkt_to_controller__msg;
		end
		ctrl_mem__send_pkt_to_controller__rdy = send_to_controller_pkt__rdy;
	end
	always @(posedge clk) begin : already_done
		if (reset | ctrl_mem__send_ctrl__rdy) begin
			element_done <= 1'd0;
			fu_crossbar_done <= 1'd0;
			routing_crossbar_done <= 1'd0;
		end
		else begin
			if (element__recv_opt__rdy)
				element_done <= 1'd1;
			if (fu_crossbar__recv_opt__rdy)
				fu_crossbar_done <= 1'd1;
			if (routing_crossbar__recv_opt__rdy)
				routing_crossbar_done <= 1'd1;
		end
	end
	assign element__clk = clk;
	assign element__reset = reset;
	assign const_mem__clk = clk;
	assign const_mem__reset = reset;
	assign routing_crossbar__clk = clk;
	assign routing_crossbar__reset = reset;
	assign fu_crossbar__clk = clk;
	assign fu_crossbar__reset = reset;
	assign register_cluster__clk = clk;
	assign register_cluster__reset = reset;
	assign ctrl_mem__clk = clk;
	assign ctrl_mem__reset = reset;
	assign tile_in_channel__clk[0] = clk;
	assign tile_in_channel__reset[0] = reset;
	assign tile_in_channel__clk[1] = clk;
	assign tile_in_channel__reset[1] = reset;
	assign tile_in_channel__clk[2] = clk;
	assign tile_in_channel__reset[2] = reset;
	assign tile_in_channel__clk[3] = clk;
	assign tile_in_channel__reset[3] = reset;
	assign tile_in_channel__clk[4] = clk;
	assign tile_in_channel__reset[4] = reset;
	assign tile_in_channel__clk[5] = clk;
	assign tile_in_channel__reset[5] = reset;
	assign tile_in_channel__clk[6] = clk;
	assign tile_in_channel__reset[6] = reset;
	assign tile_in_channel__clk[7] = clk;
	assign tile_in_channel__reset[7] = reset;
	assign tile_out_or_link__clk[0] = clk;
	assign tile_out_or_link__reset[0] = reset;
	assign tile_out_or_link__clk[1] = clk;
	assign tile_out_or_link__reset[1] = reset;
	assign tile_out_or_link__clk[2] = clk;
	assign tile_out_or_link__reset[2] = reset;
	assign tile_out_or_link__clk[3] = clk;
	assign tile_out_or_link__reset[3] = reset;
	assign tile_out_or_link__clk[4] = clk;
	assign tile_out_or_link__reset[4] = reset;
	assign tile_out_or_link__clk[5] = clk;
	assign tile_out_or_link__reset[5] = reset;
	assign tile_out_or_link__clk[6] = clk;
	assign tile_out_or_link__reset[6] = reset;
	assign tile_out_or_link__clk[7] = clk;
	assign tile_out_or_link__reset[7] = reset;
	assign element__tile_id = tile_id;
	assign ctrl_mem__cgra_id = cgra_id;
	assign ctrl_mem__tile_id = tile_id;
	assign fu_crossbar__cgra_id = cgra_id;
	assign fu_crossbar__tile_id = tile_id;
	assign routing_crossbar__cgra_id = cgra_id;
	assign routing_crossbar__tile_id = tile_id;
	assign routing_crossbar__crossbar_id = 1'd0;
	assign fu_crossbar__crossbar_id = 1'd1;
	assign element__recv_const__msg = const_mem__send_const__msg;
	assign const_mem__send_const__rdy = element__recv_const__rdy;
	assign element__recv_const__val = const_mem__send_const__val;
	assign ctrl_mem__recv_from_element__msg = element__send_to_ctrl_mem__msg;
	assign element__send_to_ctrl_mem__rdy = ctrl_mem__recv_from_element__rdy;
	assign ctrl_mem__recv_from_element__val = element__send_to_ctrl_mem__val;
	assign element__recv_from_ctrl_mem__msg = ctrl_mem__send_to_element__msg;
	assign ctrl_mem__send_to_element__rdy = element__recv_from_ctrl_mem__rdy;
	assign element__recv_from_ctrl_mem__val = ctrl_mem__send_to_element__val;
	assign routing_crossbar__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign fu_crossbar__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign element__ctrl_addr_inport = ctrl_mem__ctrl_addr_outport;
	assign element__prologue_count_inport = ctrl_mem__prologue_count_outport_fu;
	assign routing_crossbar__prologue_count_inport[573+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[573+:3];
	assign routing_crossbar__prologue_count_inport[570+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[570+:3];
	assign routing_crossbar__prologue_count_inport[567+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[567+:3];
	assign routing_crossbar__prologue_count_inport[564+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[564+:3];
	assign routing_crossbar__prologue_count_inport[561+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[561+:3];
	assign routing_crossbar__prologue_count_inport[558+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[558+:3];
	assign routing_crossbar__prologue_count_inport[555+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[555+:3];
	assign routing_crossbar__prologue_count_inport[552+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[552+:3];
	assign routing_crossbar__prologue_count_inport[549+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[549+:3];
	assign routing_crossbar__prologue_count_inport[546+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[546+:3];
	assign routing_crossbar__prologue_count_inport[543+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[543+:3];
	assign routing_crossbar__prologue_count_inport[540+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[540+:3];
	assign fu_crossbar__prologue_count_inport[93+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[93+:3];
	assign fu_crossbar__prologue_count_inport[90+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[90+:3];
	assign routing_crossbar__prologue_count_inport[537+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[537+:3];
	assign routing_crossbar__prologue_count_inport[534+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[534+:3];
	assign routing_crossbar__prologue_count_inport[531+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[531+:3];
	assign routing_crossbar__prologue_count_inport[528+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[528+:3];
	assign routing_crossbar__prologue_count_inport[525+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[525+:3];
	assign routing_crossbar__prologue_count_inport[522+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[522+:3];
	assign routing_crossbar__prologue_count_inport[519+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[519+:3];
	assign routing_crossbar__prologue_count_inport[516+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[516+:3];
	assign routing_crossbar__prologue_count_inport[513+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[513+:3];
	assign routing_crossbar__prologue_count_inport[510+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[510+:3];
	assign routing_crossbar__prologue_count_inport[507+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[507+:3];
	assign routing_crossbar__prologue_count_inport[504+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[504+:3];
	assign fu_crossbar__prologue_count_inport[87+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[87+:3];
	assign fu_crossbar__prologue_count_inport[84+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[84+:3];
	assign routing_crossbar__prologue_count_inport[501+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[501+:3];
	assign routing_crossbar__prologue_count_inport[498+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[498+:3];
	assign routing_crossbar__prologue_count_inport[495+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[495+:3];
	assign routing_crossbar__prologue_count_inport[492+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[492+:3];
	assign routing_crossbar__prologue_count_inport[489+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[489+:3];
	assign routing_crossbar__prologue_count_inport[486+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[486+:3];
	assign routing_crossbar__prologue_count_inport[483+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[483+:3];
	assign routing_crossbar__prologue_count_inport[480+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[480+:3];
	assign routing_crossbar__prologue_count_inport[477+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[477+:3];
	assign routing_crossbar__prologue_count_inport[474+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[474+:3];
	assign routing_crossbar__prologue_count_inport[471+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[471+:3];
	assign routing_crossbar__prologue_count_inport[468+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[468+:3];
	assign fu_crossbar__prologue_count_inport[81+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[81+:3];
	assign fu_crossbar__prologue_count_inport[78+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[78+:3];
	assign routing_crossbar__prologue_count_inport[465+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[465+:3];
	assign routing_crossbar__prologue_count_inport[462+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[462+:3];
	assign routing_crossbar__prologue_count_inport[459+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[459+:3];
	assign routing_crossbar__prologue_count_inport[456+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[456+:3];
	assign routing_crossbar__prologue_count_inport[453+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[453+:3];
	assign routing_crossbar__prologue_count_inport[450+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[450+:3];
	assign routing_crossbar__prologue_count_inport[447+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[447+:3];
	assign routing_crossbar__prologue_count_inport[444+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[444+:3];
	assign routing_crossbar__prologue_count_inport[441+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[441+:3];
	assign routing_crossbar__prologue_count_inport[438+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[438+:3];
	assign routing_crossbar__prologue_count_inport[435+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[435+:3];
	assign routing_crossbar__prologue_count_inport[432+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[432+:3];
	assign fu_crossbar__prologue_count_inport[75+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[75+:3];
	assign fu_crossbar__prologue_count_inport[72+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[72+:3];
	assign routing_crossbar__prologue_count_inport[429+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[429+:3];
	assign routing_crossbar__prologue_count_inport[426+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[426+:3];
	assign routing_crossbar__prologue_count_inport[423+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[423+:3];
	assign routing_crossbar__prologue_count_inport[420+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[420+:3];
	assign routing_crossbar__prologue_count_inport[417+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[417+:3];
	assign routing_crossbar__prologue_count_inport[414+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[414+:3];
	assign routing_crossbar__prologue_count_inport[411+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[411+:3];
	assign routing_crossbar__prologue_count_inport[408+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[408+:3];
	assign routing_crossbar__prologue_count_inport[405+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[405+:3];
	assign routing_crossbar__prologue_count_inport[402+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[402+:3];
	assign routing_crossbar__prologue_count_inport[399+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[399+:3];
	assign routing_crossbar__prologue_count_inport[396+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[396+:3];
	assign fu_crossbar__prologue_count_inport[69+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[69+:3];
	assign fu_crossbar__prologue_count_inport[66+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[66+:3];
	assign routing_crossbar__prologue_count_inport[393+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[393+:3];
	assign routing_crossbar__prologue_count_inport[390+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[390+:3];
	assign routing_crossbar__prologue_count_inport[387+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[387+:3];
	assign routing_crossbar__prologue_count_inport[384+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[384+:3];
	assign routing_crossbar__prologue_count_inport[381+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[381+:3];
	assign routing_crossbar__prologue_count_inport[378+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[378+:3];
	assign routing_crossbar__prologue_count_inport[375+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[375+:3];
	assign routing_crossbar__prologue_count_inport[372+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[372+:3];
	assign routing_crossbar__prologue_count_inport[369+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[369+:3];
	assign routing_crossbar__prologue_count_inport[366+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[366+:3];
	assign routing_crossbar__prologue_count_inport[363+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[363+:3];
	assign routing_crossbar__prologue_count_inport[360+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[360+:3];
	assign fu_crossbar__prologue_count_inport[63+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[63+:3];
	assign fu_crossbar__prologue_count_inport[60+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[60+:3];
	assign routing_crossbar__prologue_count_inport[357+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[357+:3];
	assign routing_crossbar__prologue_count_inport[354+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[354+:3];
	assign routing_crossbar__prologue_count_inport[351+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[351+:3];
	assign routing_crossbar__prologue_count_inport[348+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[348+:3];
	assign routing_crossbar__prologue_count_inport[345+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[345+:3];
	assign routing_crossbar__prologue_count_inport[342+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[342+:3];
	assign routing_crossbar__prologue_count_inport[339+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[339+:3];
	assign routing_crossbar__prologue_count_inport[336+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[336+:3];
	assign routing_crossbar__prologue_count_inport[333+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[333+:3];
	assign routing_crossbar__prologue_count_inport[330+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[330+:3];
	assign routing_crossbar__prologue_count_inport[327+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[327+:3];
	assign routing_crossbar__prologue_count_inport[324+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[324+:3];
	assign fu_crossbar__prologue_count_inport[57+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[57+:3];
	assign fu_crossbar__prologue_count_inport[54+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[54+:3];
	assign routing_crossbar__prologue_count_inport[321+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[321+:3];
	assign routing_crossbar__prologue_count_inport[318+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[318+:3];
	assign routing_crossbar__prologue_count_inport[315+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[315+:3];
	assign routing_crossbar__prologue_count_inport[312+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[312+:3];
	assign routing_crossbar__prologue_count_inport[309+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[309+:3];
	assign routing_crossbar__prologue_count_inport[306+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[306+:3];
	assign routing_crossbar__prologue_count_inport[303+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[303+:3];
	assign routing_crossbar__prologue_count_inport[300+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[300+:3];
	assign routing_crossbar__prologue_count_inport[297+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[297+:3];
	assign routing_crossbar__prologue_count_inport[294+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[294+:3];
	assign routing_crossbar__prologue_count_inport[291+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[291+:3];
	assign routing_crossbar__prologue_count_inport[288+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[288+:3];
	assign fu_crossbar__prologue_count_inport[51+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[51+:3];
	assign fu_crossbar__prologue_count_inport[48+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[48+:3];
	assign routing_crossbar__prologue_count_inport[285+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[285+:3];
	assign routing_crossbar__prologue_count_inport[282+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[282+:3];
	assign routing_crossbar__prologue_count_inport[279+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[279+:3];
	assign routing_crossbar__prologue_count_inport[276+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[276+:3];
	assign routing_crossbar__prologue_count_inport[273+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[273+:3];
	assign routing_crossbar__prologue_count_inport[270+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[270+:3];
	assign routing_crossbar__prologue_count_inport[267+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[267+:3];
	assign routing_crossbar__prologue_count_inport[264+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[264+:3];
	assign routing_crossbar__prologue_count_inport[261+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[261+:3];
	assign routing_crossbar__prologue_count_inport[258+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[258+:3];
	assign routing_crossbar__prologue_count_inport[255+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[255+:3];
	assign routing_crossbar__prologue_count_inport[252+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[252+:3];
	assign fu_crossbar__prologue_count_inport[45+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[45+:3];
	assign fu_crossbar__prologue_count_inport[42+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[42+:3];
	assign routing_crossbar__prologue_count_inport[249+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[249+:3];
	assign routing_crossbar__prologue_count_inport[246+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[246+:3];
	assign routing_crossbar__prologue_count_inport[243+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[243+:3];
	assign routing_crossbar__prologue_count_inport[240+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[240+:3];
	assign routing_crossbar__prologue_count_inport[237+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[237+:3];
	assign routing_crossbar__prologue_count_inport[234+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[234+:3];
	assign routing_crossbar__prologue_count_inport[231+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[231+:3];
	assign routing_crossbar__prologue_count_inport[228+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[228+:3];
	assign routing_crossbar__prologue_count_inport[225+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[225+:3];
	assign routing_crossbar__prologue_count_inport[222+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[222+:3];
	assign routing_crossbar__prologue_count_inport[219+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[219+:3];
	assign routing_crossbar__prologue_count_inport[216+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[216+:3];
	assign fu_crossbar__prologue_count_inport[39+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[39+:3];
	assign fu_crossbar__prologue_count_inport[36+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[36+:3];
	assign routing_crossbar__prologue_count_inport[213+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[213+:3];
	assign routing_crossbar__prologue_count_inport[210+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[210+:3];
	assign routing_crossbar__prologue_count_inport[207+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[207+:3];
	assign routing_crossbar__prologue_count_inport[204+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[204+:3];
	assign routing_crossbar__prologue_count_inport[201+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[201+:3];
	assign routing_crossbar__prologue_count_inport[198+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[198+:3];
	assign routing_crossbar__prologue_count_inport[195+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[195+:3];
	assign routing_crossbar__prologue_count_inport[192+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[192+:3];
	assign routing_crossbar__prologue_count_inport[189+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[189+:3];
	assign routing_crossbar__prologue_count_inport[186+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[186+:3];
	assign routing_crossbar__prologue_count_inport[183+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[183+:3];
	assign routing_crossbar__prologue_count_inport[180+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[180+:3];
	assign fu_crossbar__prologue_count_inport[33+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[33+:3];
	assign fu_crossbar__prologue_count_inport[30+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[30+:3];
	assign routing_crossbar__prologue_count_inport[177+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[177+:3];
	assign routing_crossbar__prologue_count_inport[174+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[174+:3];
	assign routing_crossbar__prologue_count_inport[171+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[171+:3];
	assign routing_crossbar__prologue_count_inport[168+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[168+:3];
	assign routing_crossbar__prologue_count_inport[165+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[165+:3];
	assign routing_crossbar__prologue_count_inport[162+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[162+:3];
	assign routing_crossbar__prologue_count_inport[159+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[159+:3];
	assign routing_crossbar__prologue_count_inport[156+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[156+:3];
	assign routing_crossbar__prologue_count_inport[153+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[153+:3];
	assign routing_crossbar__prologue_count_inport[150+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[150+:3];
	assign routing_crossbar__prologue_count_inport[147+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[147+:3];
	assign routing_crossbar__prologue_count_inport[144+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[144+:3];
	assign fu_crossbar__prologue_count_inport[27+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[27+:3];
	assign fu_crossbar__prologue_count_inport[24+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[24+:3];
	assign routing_crossbar__prologue_count_inport[141+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[141+:3];
	assign routing_crossbar__prologue_count_inport[138+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[138+:3];
	assign routing_crossbar__prologue_count_inport[135+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[135+:3];
	assign routing_crossbar__prologue_count_inport[132+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[132+:3];
	assign routing_crossbar__prologue_count_inport[129+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[129+:3];
	assign routing_crossbar__prologue_count_inport[126+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[126+:3];
	assign routing_crossbar__prologue_count_inport[123+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[123+:3];
	assign routing_crossbar__prologue_count_inport[120+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[120+:3];
	assign routing_crossbar__prologue_count_inport[117+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[117+:3];
	assign routing_crossbar__prologue_count_inport[114+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[114+:3];
	assign routing_crossbar__prologue_count_inport[111+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[111+:3];
	assign routing_crossbar__prologue_count_inport[108+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[108+:3];
	assign fu_crossbar__prologue_count_inport[21+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[21+:3];
	assign fu_crossbar__prologue_count_inport[18+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[18+:3];
	assign routing_crossbar__prologue_count_inport[105+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[105+:3];
	assign routing_crossbar__prologue_count_inport[102+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[102+:3];
	assign routing_crossbar__prologue_count_inport[99+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[99+:3];
	assign routing_crossbar__prologue_count_inport[96+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[96+:3];
	assign routing_crossbar__prologue_count_inport[93+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[93+:3];
	assign routing_crossbar__prologue_count_inport[90+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[90+:3];
	assign routing_crossbar__prologue_count_inport[87+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[87+:3];
	assign routing_crossbar__prologue_count_inport[84+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[84+:3];
	assign routing_crossbar__prologue_count_inport[81+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[81+:3];
	assign routing_crossbar__prologue_count_inport[78+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[78+:3];
	assign routing_crossbar__prologue_count_inport[75+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[75+:3];
	assign routing_crossbar__prologue_count_inport[72+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[72+:3];
	assign fu_crossbar__prologue_count_inport[15+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[15+:3];
	assign fu_crossbar__prologue_count_inport[12+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[12+:3];
	assign routing_crossbar__prologue_count_inport[69+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[69+:3];
	assign routing_crossbar__prologue_count_inport[66+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[66+:3];
	assign routing_crossbar__prologue_count_inport[63+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[63+:3];
	assign routing_crossbar__prologue_count_inport[60+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[60+:3];
	assign routing_crossbar__prologue_count_inport[57+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[57+:3];
	assign routing_crossbar__prologue_count_inport[54+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[54+:3];
	assign routing_crossbar__prologue_count_inport[51+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[51+:3];
	assign routing_crossbar__prologue_count_inport[48+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[48+:3];
	assign routing_crossbar__prologue_count_inport[45+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[45+:3];
	assign routing_crossbar__prologue_count_inport[42+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[42+:3];
	assign routing_crossbar__prologue_count_inport[39+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[39+:3];
	assign routing_crossbar__prologue_count_inport[36+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[36+:3];
	assign fu_crossbar__prologue_count_inport[9+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[9+:3];
	assign fu_crossbar__prologue_count_inport[6+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[6+:3];
	assign routing_crossbar__prologue_count_inport[33+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[33+:3];
	assign routing_crossbar__prologue_count_inport[30+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[30+:3];
	assign routing_crossbar__prologue_count_inport[27+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[27+:3];
	assign routing_crossbar__prologue_count_inport[24+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[24+:3];
	assign routing_crossbar__prologue_count_inport[21+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[21+:3];
	assign routing_crossbar__prologue_count_inport[18+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[18+:3];
	assign routing_crossbar__prologue_count_inport[15+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[15+:3];
	assign routing_crossbar__prologue_count_inport[12+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[12+:3];
	assign routing_crossbar__prologue_count_inport[9+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[9+:3];
	assign routing_crossbar__prologue_count_inport[6+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[6+:3];
	assign routing_crossbar__prologue_count_inport[3+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[3+:3];
	assign routing_crossbar__prologue_count_inport[0+:3] = ctrl_mem__prologue_count_outport_routing_crossbar[0+:3];
	assign fu_crossbar__prologue_count_inport[3+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[3+:3];
	assign fu_crossbar__prologue_count_inport[0+:3] = ctrl_mem__prologue_count_outport_fu_crossbar[0+:3];
	assign element__to_mem_raddr__rdy[14+:1] = 1'd0;
	assign element__from_mem_rdata__val[14+:1] = 1'd0;
	assign element__from_mem_rdata__msg[266+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[14+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[14+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[13+:1] = 1'd0;
	assign element__from_mem_rdata__val[13+:1] = 1'd0;
	assign element__from_mem_rdata__msg[247+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[13+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[13+:1] = 1'd0;
	assign to_mem_raddr__msg = element__to_mem_raddr__msg[96+:8];
	assign element__to_mem_raddr__rdy[12+:1] = to_mem_raddr__rdy;
	assign to_mem_raddr__val = element__to_mem_raddr__val[12+:1];
	assign element__from_mem_rdata__msg[228+:19] = from_mem_rdata__msg;
	assign from_mem_rdata__rdy = element__from_mem_rdata__rdy[12+:1];
	assign element__from_mem_rdata__val[12+:1] = from_mem_rdata__val;
	assign to_mem_waddr__msg = element__to_mem_waddr__msg[96+:8];
	assign element__to_mem_waddr__rdy[12+:1] = to_mem_waddr__rdy;
	assign to_mem_waddr__val = element__to_mem_waddr__val[12+:1];
	assign to_mem_wdata__msg = element__to_mem_wdata__msg[228+:19];
	assign element__to_mem_wdata__rdy[12+:1] = to_mem_wdata__rdy;
	assign to_mem_wdata__val = element__to_mem_wdata__val[12+:1];
	assign element__to_mem_raddr__rdy[11+:1] = 1'd0;
	assign element__from_mem_rdata__val[11+:1] = 1'd0;
	assign element__from_mem_rdata__msg[209+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[11+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[11+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[10+:1] = 1'd0;
	assign element__from_mem_rdata__val[10+:1] = 1'd0;
	assign element__from_mem_rdata__msg[190+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[10+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[10+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[9+:1] = 1'd0;
	assign element__from_mem_rdata__val[9+:1] = 1'd0;
	assign element__from_mem_rdata__msg[171+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[9+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[9+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[8+:1] = 1'd0;
	assign element__from_mem_rdata__val[8+:1] = 1'd0;
	assign element__from_mem_rdata__msg[152+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[8+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[8+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[7+:1] = 1'd0;
	assign element__from_mem_rdata__val[7+:1] = 1'd0;
	assign element__from_mem_rdata__msg[133+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[7+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[7+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[6+:1] = 1'd0;
	assign element__from_mem_rdata__val[6+:1] = 1'd0;
	assign element__from_mem_rdata__msg[114+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[6+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[6+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[5+:1] = 1'd0;
	assign element__from_mem_rdata__val[5+:1] = 1'd0;
	assign element__from_mem_rdata__msg[95+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[5+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[5+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[4+:1] = 1'd0;
	assign element__from_mem_rdata__val[4+:1] = 1'd0;
	assign element__from_mem_rdata__msg[76+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[4+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[4+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[3+:1] = 1'd0;
	assign element__from_mem_rdata__val[3+:1] = 1'd0;
	assign element__from_mem_rdata__msg[57+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[3+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[3+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[2+:1] = 1'd0;
	assign element__from_mem_rdata__val[2+:1] = 1'd0;
	assign element__from_mem_rdata__msg[38+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[2+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[2+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[1+:1] = 1'd0;
	assign element__from_mem_rdata__val[1+:1] = 1'd0;
	assign element__from_mem_rdata__msg[19+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[1+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[1+:1] = 1'd0;
	assign element__to_mem_raddr__rdy[0+:1] = 1'd0;
	assign element__from_mem_rdata__val[0+:1] = 1'd0;
	assign element__from_mem_rdata__msg[0+:19] = 19'h00000;
	assign element__to_mem_waddr__rdy[0+:1] = 1'd0;
	assign element__to_mem_wdata__rdy[0+:1] = 1'd0;
	assign tile_in_channel__recv__msg[0] = recv_data__msg[133+:19];
	assign recv_data__rdy[7+:1] = tile_in_channel__recv__rdy[0];
	assign tile_in_channel__recv__val[0] = recv_data__val[7+:1];
	assign routing_crossbar__recv_data__msg[209+:19] = tile_in_channel__send__msg[0];
	assign tile_in_channel__send__rdy[0] = routing_crossbar__recv_data__rdy[11+:1];
	assign routing_crossbar__recv_data__val[11+:1] = tile_in_channel__send__val[0];
	assign tile_in_channel__recv__msg[1] = recv_data__msg[114+:19];
	assign recv_data__rdy[6+:1] = tile_in_channel__recv__rdy[1];
	assign tile_in_channel__recv__val[1] = recv_data__val[6+:1];
	assign routing_crossbar__recv_data__msg[190+:19] = tile_in_channel__send__msg[1];
	assign tile_in_channel__send__rdy[1] = routing_crossbar__recv_data__rdy[10+:1];
	assign routing_crossbar__recv_data__val[10+:1] = tile_in_channel__send__val[1];
	assign tile_in_channel__recv__msg[2] = recv_data__msg[95+:19];
	assign recv_data__rdy[5+:1] = tile_in_channel__recv__rdy[2];
	assign tile_in_channel__recv__val[2] = recv_data__val[5+:1];
	assign routing_crossbar__recv_data__msg[171+:19] = tile_in_channel__send__msg[2];
	assign tile_in_channel__send__rdy[2] = routing_crossbar__recv_data__rdy[9+:1];
	assign routing_crossbar__recv_data__val[9+:1] = tile_in_channel__send__val[2];
	assign tile_in_channel__recv__msg[3] = recv_data__msg[76+:19];
	assign recv_data__rdy[4+:1] = tile_in_channel__recv__rdy[3];
	assign tile_in_channel__recv__val[3] = recv_data__val[4+:1];
	assign routing_crossbar__recv_data__msg[152+:19] = tile_in_channel__send__msg[3];
	assign tile_in_channel__send__rdy[3] = routing_crossbar__recv_data__rdy[8+:1];
	assign routing_crossbar__recv_data__val[8+:1] = tile_in_channel__send__val[3];
	assign tile_in_channel__recv__msg[4] = recv_data__msg[57+:19];
	assign recv_data__rdy[3+:1] = tile_in_channel__recv__rdy[4];
	assign tile_in_channel__recv__val[4] = recv_data__val[3+:1];
	assign routing_crossbar__recv_data__msg[133+:19] = tile_in_channel__send__msg[4];
	assign tile_in_channel__send__rdy[4] = routing_crossbar__recv_data__rdy[7+:1];
	assign routing_crossbar__recv_data__val[7+:1] = tile_in_channel__send__val[4];
	assign tile_in_channel__recv__msg[5] = recv_data__msg[38+:19];
	assign recv_data__rdy[2+:1] = tile_in_channel__recv__rdy[5];
	assign tile_in_channel__recv__val[5] = recv_data__val[2+:1];
	assign routing_crossbar__recv_data__msg[114+:19] = tile_in_channel__send__msg[5];
	assign tile_in_channel__send__rdy[5] = routing_crossbar__recv_data__rdy[6+:1];
	assign routing_crossbar__recv_data__val[6+:1] = tile_in_channel__send__val[5];
	assign tile_in_channel__recv__msg[6] = recv_data__msg[19+:19];
	assign recv_data__rdy[1+:1] = tile_in_channel__recv__rdy[6];
	assign tile_in_channel__recv__val[6] = recv_data__val[1+:1];
	assign routing_crossbar__recv_data__msg[95+:19] = tile_in_channel__send__msg[6];
	assign tile_in_channel__send__rdy[6] = routing_crossbar__recv_data__rdy[5+:1];
	assign routing_crossbar__recv_data__val[5+:1] = tile_in_channel__send__val[6];
	assign tile_in_channel__recv__msg[7] = recv_data__msg[0+:19];
	assign recv_data__rdy[0+:1] = tile_in_channel__recv__rdy[7];
	assign tile_in_channel__recv__val[7] = recv_data__val[0+:1];
	assign routing_crossbar__recv_data__msg[76+:19] = tile_in_channel__send__msg[7];
	assign tile_in_channel__send__rdy[7] = routing_crossbar__recv_data__rdy[4+:1];
	assign routing_crossbar__recv_data__val[4+:1] = tile_in_channel__send__val[7];
	assign routing_crossbar__recv_data__msg[57+:19] = register_cluster__send_data_to_routing_crossbar__msg[57+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[3+:1] = routing_crossbar__recv_data__rdy[3+:1];
	assign routing_crossbar__recv_data__val[3+:1] = register_cluster__send_data_to_routing_crossbar__val[3+:1];
	assign routing_crossbar__recv_data__msg[38+:19] = register_cluster__send_data_to_routing_crossbar__msg[38+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[2+:1] = routing_crossbar__recv_data__rdy[2+:1];
	assign routing_crossbar__recv_data__val[2+:1] = register_cluster__send_data_to_routing_crossbar__val[2+:1];
	assign routing_crossbar__recv_data__msg[19+:19] = register_cluster__send_data_to_routing_crossbar__msg[19+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[1+:1] = routing_crossbar__recv_data__rdy[1+:1];
	assign routing_crossbar__recv_data__val[1+:1] = register_cluster__send_data_to_routing_crossbar__val[1+:1];
	assign routing_crossbar__recv_data__msg[0+:19] = register_cluster__send_data_to_routing_crossbar__msg[0+:19];
	assign register_cluster__send_data_to_routing_crossbar__rdy[0+:1] = routing_crossbar__recv_data__rdy[0+:1];
	assign routing_crossbar__recv_data__val[0+:1] = register_cluster__send_data_to_routing_crossbar__val[0+:1];
	assign routing_crossbar__crossbar_outport[44+:4] = ctrl_mem__send_ctrl__msg[76+:4];
	assign fu_crossbar__crossbar_outport[22+:2] = ctrl_mem__send_ctrl__msg[52+:2];
	assign routing_crossbar__crossbar_outport[40+:4] = ctrl_mem__send_ctrl__msg[80+:4];
	assign fu_crossbar__crossbar_outport[20+:2] = ctrl_mem__send_ctrl__msg[54+:2];
	assign routing_crossbar__crossbar_outport[36+:4] = ctrl_mem__send_ctrl__msg[84+:4];
	assign fu_crossbar__crossbar_outport[18+:2] = ctrl_mem__send_ctrl__msg[56+:2];
	assign routing_crossbar__crossbar_outport[32+:4] = ctrl_mem__send_ctrl__msg[88+:4];
	assign fu_crossbar__crossbar_outport[16+:2] = ctrl_mem__send_ctrl__msg[58+:2];
	assign routing_crossbar__crossbar_outport[28+:4] = ctrl_mem__send_ctrl__msg[92+:4];
	assign fu_crossbar__crossbar_outport[14+:2] = ctrl_mem__send_ctrl__msg[60+:2];
	assign routing_crossbar__crossbar_outport[24+:4] = ctrl_mem__send_ctrl__msg[96+:4];
	assign fu_crossbar__crossbar_outport[12+:2] = ctrl_mem__send_ctrl__msg[62+:2];
	assign routing_crossbar__crossbar_outport[20+:4] = ctrl_mem__send_ctrl__msg[100+:4];
	assign fu_crossbar__crossbar_outport[10+:2] = ctrl_mem__send_ctrl__msg[64+:2];
	assign routing_crossbar__crossbar_outport[16+:4] = ctrl_mem__send_ctrl__msg[104+:4];
	assign fu_crossbar__crossbar_outport[8+:2] = ctrl_mem__send_ctrl__msg[66+:2];
	assign routing_crossbar__crossbar_outport[12+:4] = ctrl_mem__send_ctrl__msg[108+:4];
	assign fu_crossbar__crossbar_outport[6+:2] = ctrl_mem__send_ctrl__msg[68+:2];
	assign routing_crossbar__crossbar_outport[8+:4] = ctrl_mem__send_ctrl__msg[112+:4];
	assign fu_crossbar__crossbar_outport[4+:2] = ctrl_mem__send_ctrl__msg[70+:2];
	assign routing_crossbar__crossbar_outport[4+:4] = ctrl_mem__send_ctrl__msg[116+:4];
	assign fu_crossbar__crossbar_outport[2+:2] = ctrl_mem__send_ctrl__msg[72+:2];
	assign routing_crossbar__crossbar_outport[0+:4] = ctrl_mem__send_ctrl__msg[120+:4];
	assign fu_crossbar__crossbar_outport[0+:2] = ctrl_mem__send_ctrl__msg[74+:2];
	assign fu_crossbar__recv_data__msg[19+:19] = element__send_out__msg[19+:19];
	assign element__send_out__rdy[1+:1] = fu_crossbar__recv_data__rdy[1+:1];
	assign fu_crossbar__recv_data__val[1+:1] = element__send_out__val[1+:1];
	assign fu_crossbar__recv_data__msg[0+:19] = element__send_out__msg[0+:19];
	assign element__send_out__rdy[0+:1] = fu_crossbar__recv_data__rdy[0+:1];
	assign fu_crossbar__recv_data__val[0+:1] = element__send_out__val[0+:1];
	assign tile_out_or_link__recv_fu__msg[0] = fu_crossbar__send_data__msg[209+:19];
	assign fu_crossbar__send_data__rdy[11+:1] = tile_out_or_link__recv_fu__rdy[0];
	assign tile_out_or_link__recv_fu__val[0] = fu_crossbar__send_data__val[11+:1];
	assign tile_out_or_link__recv_xbar__msg[0] = routing_crossbar__send_data__msg[209+:19];
	assign routing_crossbar__send_data__rdy[11+:1] = tile_out_or_link__recv_xbar__rdy[0];
	assign tile_out_or_link__recv_xbar__val[0] = routing_crossbar__send_data__val[11+:1];
	assign send_data__msg[133+:19] = tile_out_or_link__send__msg[0];
	assign tile_out_or_link__send__rdy[0] = send_data__rdy[7+:1];
	assign send_data__val[7+:1] = tile_out_or_link__send__val[0];
	assign tile_out_or_link__recv_fu__msg[1] = fu_crossbar__send_data__msg[190+:19];
	assign fu_crossbar__send_data__rdy[10+:1] = tile_out_or_link__recv_fu__rdy[1];
	assign tile_out_or_link__recv_fu__val[1] = fu_crossbar__send_data__val[10+:1];
	assign tile_out_or_link__recv_xbar__msg[1] = routing_crossbar__send_data__msg[190+:19];
	assign routing_crossbar__send_data__rdy[10+:1] = tile_out_or_link__recv_xbar__rdy[1];
	assign tile_out_or_link__recv_xbar__val[1] = routing_crossbar__send_data__val[10+:1];
	assign send_data__msg[114+:19] = tile_out_or_link__send__msg[1];
	assign tile_out_or_link__send__rdy[1] = send_data__rdy[6+:1];
	assign send_data__val[6+:1] = tile_out_or_link__send__val[1];
	assign tile_out_or_link__recv_fu__msg[2] = fu_crossbar__send_data__msg[171+:19];
	assign fu_crossbar__send_data__rdy[9+:1] = tile_out_or_link__recv_fu__rdy[2];
	assign tile_out_or_link__recv_fu__val[2] = fu_crossbar__send_data__val[9+:1];
	assign tile_out_or_link__recv_xbar__msg[2] = routing_crossbar__send_data__msg[171+:19];
	assign routing_crossbar__send_data__rdy[9+:1] = tile_out_or_link__recv_xbar__rdy[2];
	assign tile_out_or_link__recv_xbar__val[2] = routing_crossbar__send_data__val[9+:1];
	assign send_data__msg[95+:19] = tile_out_or_link__send__msg[2];
	assign tile_out_or_link__send__rdy[2] = send_data__rdy[5+:1];
	assign send_data__val[5+:1] = tile_out_or_link__send__val[2];
	assign tile_out_or_link__recv_fu__msg[3] = fu_crossbar__send_data__msg[152+:19];
	assign fu_crossbar__send_data__rdy[8+:1] = tile_out_or_link__recv_fu__rdy[3];
	assign tile_out_or_link__recv_fu__val[3] = fu_crossbar__send_data__val[8+:1];
	assign tile_out_or_link__recv_xbar__msg[3] = routing_crossbar__send_data__msg[152+:19];
	assign routing_crossbar__send_data__rdy[8+:1] = tile_out_or_link__recv_xbar__rdy[3];
	assign tile_out_or_link__recv_xbar__val[3] = routing_crossbar__send_data__val[8+:1];
	assign send_data__msg[76+:19] = tile_out_or_link__send__msg[3];
	assign tile_out_or_link__send__rdy[3] = send_data__rdy[4+:1];
	assign send_data__val[4+:1] = tile_out_or_link__send__val[3];
	assign tile_out_or_link__recv_fu__msg[4] = fu_crossbar__send_data__msg[133+:19];
	assign fu_crossbar__send_data__rdy[7+:1] = tile_out_or_link__recv_fu__rdy[4];
	assign tile_out_or_link__recv_fu__val[4] = fu_crossbar__send_data__val[7+:1];
	assign tile_out_or_link__recv_xbar__msg[4] = routing_crossbar__send_data__msg[133+:19];
	assign routing_crossbar__send_data__rdy[7+:1] = tile_out_or_link__recv_xbar__rdy[4];
	assign tile_out_or_link__recv_xbar__val[4] = routing_crossbar__send_data__val[7+:1];
	assign send_data__msg[57+:19] = tile_out_or_link__send__msg[4];
	assign tile_out_or_link__send__rdy[4] = send_data__rdy[3+:1];
	assign send_data__val[3+:1] = tile_out_or_link__send__val[4];
	assign tile_out_or_link__recv_fu__msg[5] = fu_crossbar__send_data__msg[114+:19];
	assign fu_crossbar__send_data__rdy[6+:1] = tile_out_or_link__recv_fu__rdy[5];
	assign tile_out_or_link__recv_fu__val[5] = fu_crossbar__send_data__val[6+:1];
	assign tile_out_or_link__recv_xbar__msg[5] = routing_crossbar__send_data__msg[114+:19];
	assign routing_crossbar__send_data__rdy[6+:1] = tile_out_or_link__recv_xbar__rdy[5];
	assign tile_out_or_link__recv_xbar__val[5] = routing_crossbar__send_data__val[6+:1];
	assign send_data__msg[38+:19] = tile_out_or_link__send__msg[5];
	assign tile_out_or_link__send__rdy[5] = send_data__rdy[2+:1];
	assign send_data__val[2+:1] = tile_out_or_link__send__val[5];
	assign tile_out_or_link__recv_fu__msg[6] = fu_crossbar__send_data__msg[95+:19];
	assign fu_crossbar__send_data__rdy[5+:1] = tile_out_or_link__recv_fu__rdy[6];
	assign tile_out_or_link__recv_fu__val[6] = fu_crossbar__send_data__val[5+:1];
	assign tile_out_or_link__recv_xbar__msg[6] = routing_crossbar__send_data__msg[95+:19];
	assign routing_crossbar__send_data__rdy[5+:1] = tile_out_or_link__recv_xbar__rdy[6];
	assign tile_out_or_link__recv_xbar__val[6] = routing_crossbar__send_data__val[5+:1];
	assign send_data__msg[19+:19] = tile_out_or_link__send__msg[6];
	assign tile_out_or_link__send__rdy[6] = send_data__rdy[1+:1];
	assign send_data__val[1+:1] = tile_out_or_link__send__val[6];
	assign tile_out_or_link__recv_fu__msg[7] = fu_crossbar__send_data__msg[76+:19];
	assign fu_crossbar__send_data__rdy[4+:1] = tile_out_or_link__recv_fu__rdy[7];
	assign tile_out_or_link__recv_fu__val[7] = fu_crossbar__send_data__val[4+:1];
	assign tile_out_or_link__recv_xbar__msg[7] = routing_crossbar__send_data__msg[76+:19];
	assign routing_crossbar__send_data__rdy[4+:1] = tile_out_or_link__recv_xbar__rdy[7];
	assign tile_out_or_link__recv_xbar__val[7] = routing_crossbar__send_data__val[4+:1];
	assign send_data__msg[0+:19] = tile_out_or_link__send__msg[7];
	assign tile_out_or_link__send__rdy[7] = send_data__rdy[0+:1];
	assign send_data__val[0+:1] = tile_out_or_link__send__val[7];
	assign register_cluster__recv_data_from_routing_crossbar__msg[57+:19] = routing_crossbar__send_data__msg[57+:19];
	assign routing_crossbar__send_data__rdy[3+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[3+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[3+:1] = routing_crossbar__send_data__val[3+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[57+:19] = fu_crossbar__send_data__msg[57+:19];
	assign fu_crossbar__send_data__rdy[3+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[3+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[3+:1] = fu_crossbar__send_data__val[3+:1];
	assign register_cluster__recv_data_from_const__msg[57+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[3+:1] = 1'd0;
	assign element__recv_in__msg[57+:19] = register_cluster__send_data_to_fu__msg[57+:19];
	assign register_cluster__send_data_to_fu__rdy[3+:1] = element__recv_in__rdy[3+:1];
	assign element__recv_in__val[3+:1] = register_cluster__send_data_to_fu__val[3+:1];
	assign register_cluster__inport_opt = ctrl_mem__send_ctrl__msg;
	assign register_cluster__recv_data_from_routing_crossbar__msg[38+:19] = routing_crossbar__send_data__msg[38+:19];
	assign routing_crossbar__send_data__rdy[2+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[2+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[2+:1] = routing_crossbar__send_data__val[2+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[38+:19] = fu_crossbar__send_data__msg[38+:19];
	assign fu_crossbar__send_data__rdy[2+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[2+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[2+:1] = fu_crossbar__send_data__val[2+:1];
	assign register_cluster__recv_data_from_const__msg[38+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[2+:1] = 1'd0;
	assign element__recv_in__msg[38+:19] = register_cluster__send_data_to_fu__msg[38+:19];
	assign register_cluster__send_data_to_fu__rdy[2+:1] = element__recv_in__rdy[2+:1];
	assign element__recv_in__val[2+:1] = register_cluster__send_data_to_fu__val[2+:1];
	assign register_cluster__recv_data_from_routing_crossbar__msg[19+:19] = routing_crossbar__send_data__msg[19+:19];
	assign routing_crossbar__send_data__rdy[1+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[1+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[1+:1] = routing_crossbar__send_data__val[1+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[19+:19] = fu_crossbar__send_data__msg[19+:19];
	assign fu_crossbar__send_data__rdy[1+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[1+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[1+:1] = fu_crossbar__send_data__val[1+:1];
	assign register_cluster__recv_data_from_const__msg[19+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[1+:1] = 1'd0;
	assign element__recv_in__msg[19+:19] = register_cluster__send_data_to_fu__msg[19+:19];
	assign register_cluster__send_data_to_fu__rdy[1+:1] = element__recv_in__rdy[1+:1];
	assign element__recv_in__val[1+:1] = register_cluster__send_data_to_fu__val[1+:1];
	assign register_cluster__recv_data_from_routing_crossbar__msg[0+:19] = routing_crossbar__send_data__msg[0+:19];
	assign routing_crossbar__send_data__rdy[0+:1] = register_cluster__recv_data_from_routing_crossbar__rdy[0+:1];
	assign register_cluster__recv_data_from_routing_crossbar__val[0+:1] = routing_crossbar__send_data__val[0+:1];
	assign register_cluster__recv_data_from_fu_crossbar__msg[0+:19] = fu_crossbar__send_data__msg[0+:19];
	assign fu_crossbar__send_data__rdy[0+:1] = register_cluster__recv_data_from_fu_crossbar__rdy[0+:1];
	assign register_cluster__recv_data_from_fu_crossbar__val[0+:1] = fu_crossbar__send_data__val[0+:1];
	assign register_cluster__recv_data_from_const__msg[0+:19] = 19'h00000;
	assign register_cluster__recv_data_from_const__val[0+:1] = 1'd0;
	assign element__recv_in__msg[0+:19] = register_cluster__send_data_to_fu__msg[0+:19];
	assign register_cluster__send_data_to_fu__rdy[0+:1] = element__recv_in__rdy[0+:1];
	assign element__recv_in__val[0+:1] = register_cluster__send_data_to_fu__val[0+:1];
	assign element__clear[14+:1] = 1'd0;
	assign element__clear[13+:1] = 1'd0;
	assign element__clear[12+:1] = 1'd0;
	assign element__clear[11+:1] = 1'd0;
	assign element__clear[10+:1] = 1'd0;
	assign element__clear[9+:1] = 1'd0;
	assign element__clear[8+:1] = 1'd0;
	assign element__clear[7+:1] = 1'd0;
	assign element__clear[6+:1] = 1'd0;
	assign element__clear[5+:1] = 1'd0;
	assign element__clear[4+:1] = 1'd0;
	assign element__clear[3+:1] = 1'd0;
	assign element__clear[2+:1] = 1'd0;
	assign element__clear[1+:1] = 1'd0;
	assign element__clear[0+:1] = 1'd0;
	assign fu_crossbar__clear = 1'd0;
	assign routing_crossbar__clear = 1'd0;
	initial _sv2v_0 = 0;
endmodule
module Cgra4x4TemplateRTL (
	address_lower,
	address_upper,
	cgra_id,
	clk,
	reset,
	recv_from_cpu_pkt__msg,
	recv_from_cpu_pkt__rdy,
	recv_from_cpu_pkt__val,
	recv_from_inter_cgra_noc__msg,
	recv_from_inter_cgra_noc__rdy,
	recv_from_inter_cgra_noc__val,
	send_to_cpu_pkt__msg,
	send_to_cpu_pkt__rdy,
	send_to_cpu_pkt__val,
	send_to_inter_cgra_noc__msg,
	send_to_inter_cgra_noc__rdy,
	send_to_inter_cgra_noc__val
);
	input wire [7:0] address_lower;
	input wire [7:0] address_upper;
	input wire [0:0] cgra_id;
	input wire [0:0] clk;
	input wire [0:0] reset;
	input wire [204:0] recv_from_cpu_pkt__msg;
	output wire [0:0] recv_from_cpu_pkt__rdy;
	input wire [0:0] recv_from_cpu_pkt__val;
	input wire [208:0] recv_from_inter_cgra_noc__msg;
	output wire [0:0] recv_from_inter_cgra_noc__rdy;
	input wire [0:0] recv_from_inter_cgra_noc__val;
	output wire [204:0] send_to_cpu_pkt__msg;
	input wire [0:0] send_to_cpu_pkt__rdy;
	output wire [0:0] send_to_cpu_pkt__val;
	output wire [208:0] send_to_inter_cgra_noc__msg;
	input wire [0:0] send_to_inter_cgra_noc__rdy;
	output wire [0:0] send_to_inter_cgra_noc__val;
	wire [0:0] bypass_queue__clk;
	wire [0:0] bypass_queue__count;
	wire [0:0] bypass_queue__reset;
	wire [208:0] bypass_queue__recv__msg;
	wire [0:0] bypass_queue__recv__rdy;
	wire [0:0] bypass_queue__recv__val;
	wire [208:0] bypass_queue__send__msg;
	wire [0:0] bypass_queue__send__rdy;
	wire [0:0] bypass_queue__send__val;
	BypassQueueRTL__0ff1456874621c5a bypass_queue(
		.clk(bypass_queue__clk),
		.count(bypass_queue__count),
		.reset(bypass_queue__reset),
		.recv__msg(bypass_queue__recv__msg),
		.recv__rdy(bypass_queue__recv__rdy),
		.recv__val(bypass_queue__recv__val),
		.send__msg(bypass_queue__send__msg),
		.send__rdy(bypass_queue__send__rdy),
		.send__val(bypass_queue__send__val)
	);
	wire [0:0] controller__cgra_id;
	wire [0:0] controller__clk;
	wire [0:0] controller__reset;
	wire [204:0] controller__recv_from_cpu_pkt__msg;
	wire [0:0] controller__recv_from_cpu_pkt__rdy;
	wire [0:0] controller__recv_from_cpu_pkt__val;
	wire [204:0] controller__recv_from_ctrl_ring_pkt__msg;
	wire [0:0] controller__recv_from_ctrl_ring_pkt__rdy;
	wire [0:0] controller__recv_from_ctrl_ring_pkt__val;
	wire [208:0] controller__recv_from_inter_cgra_noc__msg;
	wire [0:0] controller__recv_from_inter_cgra_noc__rdy;
	wire [0:0] controller__recv_from_inter_cgra_noc__val;
	wire [208:0] controller__recv_from_tile_load_request_pkt__msg;
	wire [0:0] controller__recv_from_tile_load_request_pkt__rdy;
	wire [0:0] controller__recv_from_tile_load_request_pkt__val;
	wire [208:0] controller__recv_from_tile_load_response_pkt__msg;
	wire [0:0] controller__recv_from_tile_load_response_pkt__rdy;
	wire [0:0] controller__recv_from_tile_load_response_pkt__val;
	wire [208:0] controller__recv_from_tile_store_request_pkt__msg;
	wire [0:0] controller__recv_from_tile_store_request_pkt__rdy;
	wire [0:0] controller__recv_from_tile_store_request_pkt__val;
	wire [204:0] controller__send_to_cpu_pkt__msg;
	wire [0:0] controller__send_to_cpu_pkt__rdy;
	wire [0:0] controller__send_to_cpu_pkt__val;
	wire [204:0] controller__send_to_ctrl_ring_pkt__msg;
	wire [0:0] controller__send_to_ctrl_ring_pkt__rdy;
	wire [0:0] controller__send_to_ctrl_ring_pkt__val;
	wire [208:0] controller__send_to_inter_cgra_noc__msg;
	wire [0:0] controller__send_to_inter_cgra_noc__rdy;
	wire [0:0] controller__send_to_inter_cgra_noc__val;
	wire [208:0] controller__send_to_mem_load_request__msg;
	wire [0:0] controller__send_to_mem_load_request__rdy;
	wire [0:0] controller__send_to_mem_load_request__val;
	wire [208:0] controller__send_to_mem_store_request__msg;
	wire [0:0] controller__send_to_mem_store_request__rdy;
	wire [0:0] controller__send_to_mem_store_request__val;
	wire [208:0] controller__send_to_tile_load_response__msg;
	wire [0:0] controller__send_to_tile_load_response__rdy;
	wire [0:0] controller__send_to_tile_load_response__val;
	ControllerRTL__2dd25490dd3ae9a4 controller(
		.cgra_id(controller__cgra_id),
		.clk(controller__clk),
		.reset(controller__reset),
		.recv_from_cpu_pkt__msg(controller__recv_from_cpu_pkt__msg),
		.recv_from_cpu_pkt__rdy(controller__recv_from_cpu_pkt__rdy),
		.recv_from_cpu_pkt__val(controller__recv_from_cpu_pkt__val),
		.recv_from_ctrl_ring_pkt__msg(controller__recv_from_ctrl_ring_pkt__msg),
		.recv_from_ctrl_ring_pkt__rdy(controller__recv_from_ctrl_ring_pkt__rdy),
		.recv_from_ctrl_ring_pkt__val(controller__recv_from_ctrl_ring_pkt__val),
		.recv_from_inter_cgra_noc__msg(controller__recv_from_inter_cgra_noc__msg),
		.recv_from_inter_cgra_noc__rdy(controller__recv_from_inter_cgra_noc__rdy),
		.recv_from_inter_cgra_noc__val(controller__recv_from_inter_cgra_noc__val),
		.recv_from_tile_load_request_pkt__msg(controller__recv_from_tile_load_request_pkt__msg),
		.recv_from_tile_load_request_pkt__rdy(controller__recv_from_tile_load_request_pkt__rdy),
		.recv_from_tile_load_request_pkt__val(controller__recv_from_tile_load_request_pkt__val),
		.recv_from_tile_load_response_pkt__msg(controller__recv_from_tile_load_response_pkt__msg),
		.recv_from_tile_load_response_pkt__rdy(controller__recv_from_tile_load_response_pkt__rdy),
		.recv_from_tile_load_response_pkt__val(controller__recv_from_tile_load_response_pkt__val),
		.recv_from_tile_store_request_pkt__msg(controller__recv_from_tile_store_request_pkt__msg),
		.recv_from_tile_store_request_pkt__rdy(controller__recv_from_tile_store_request_pkt__rdy),
		.recv_from_tile_store_request_pkt__val(controller__recv_from_tile_store_request_pkt__val),
		.send_to_cpu_pkt__msg(controller__send_to_cpu_pkt__msg),
		.send_to_cpu_pkt__rdy(controller__send_to_cpu_pkt__rdy),
		.send_to_cpu_pkt__val(controller__send_to_cpu_pkt__val),
		.send_to_ctrl_ring_pkt__msg(controller__send_to_ctrl_ring_pkt__msg),
		.send_to_ctrl_ring_pkt__rdy(controller__send_to_ctrl_ring_pkt__rdy),
		.send_to_ctrl_ring_pkt__val(controller__send_to_ctrl_ring_pkt__val),
		.send_to_inter_cgra_noc__msg(controller__send_to_inter_cgra_noc__msg),
		.send_to_inter_cgra_noc__rdy(controller__send_to_inter_cgra_noc__rdy),
		.send_to_inter_cgra_noc__val(controller__send_to_inter_cgra_noc__val),
		.send_to_mem_load_request__msg(controller__send_to_mem_load_request__msg),
		.send_to_mem_load_request__rdy(controller__send_to_mem_load_request__rdy),
		.send_to_mem_load_request__val(controller__send_to_mem_load_request__val),
		.send_to_mem_store_request__msg(controller__send_to_mem_store_request__msg),
		.send_to_mem_store_request__rdy(controller__send_to_mem_store_request__rdy),
		.send_to_mem_store_request__val(controller__send_to_mem_store_request__val),
		.send_to_tile_load_response__msg(controller__send_to_tile_load_response__msg),
		.send_to_tile_load_response__rdy(controller__send_to_tile_load_response__rdy),
		.send_to_tile_load_response__val(controller__send_to_tile_load_response__val)
	);
	wire [0:0] ctrl_ring__clk;
	wire [0:0] ctrl_ring__reset;
	wire [3484:0] ctrl_ring__recv__msg;
	wire [16:0] ctrl_ring__recv__rdy;
	wire [16:0] ctrl_ring__recv__val;
	wire [3484:0] ctrl_ring__send__msg;
	wire [16:0] ctrl_ring__send__rdy;
	wire [16:0] ctrl_ring__send__val;
	RingNetworkRTL__da41cccc3ca371d8 ctrl_ring(
		.clk(ctrl_ring__clk),
		.reset(ctrl_ring__reset),
		.recv__msg(ctrl_ring__recv__msg),
		.recv__rdy(ctrl_ring__recv__rdy),
		.recv__val(ctrl_ring__recv__val),
		.send__msg(ctrl_ring__send__msg),
		.send__rdy(ctrl_ring__send__rdy),
		.send__val(ctrl_ring__send__val)
	);
	wire [7:0] data_mem__address_lower;
	wire [7:0] data_mem__address_upper;
	wire [0:0] data_mem__cgra_id;
	wire [0:0] data_mem__clk;
	wire [0:0] data_mem__reset;
	wire [208:0] data_mem__recv_from_noc_load_request__msg;
	wire [0:0] data_mem__recv_from_noc_load_request__rdy;
	wire [0:0] data_mem__recv_from_noc_load_request__val;
	wire [208:0] data_mem__recv_from_noc_load_response_pkt__msg;
	wire [0:0] data_mem__recv_from_noc_load_response_pkt__rdy;
	wire [0:0] data_mem__recv_from_noc_load_response_pkt__val;
	wire [208:0] data_mem__recv_from_noc_store_request__msg;
	wire [0:0] data_mem__recv_from_noc_store_request__rdy;
	wire [0:0] data_mem__recv_from_noc_store_request__val;
	wire [55:0] data_mem__recv_raddr__msg;
	wire [6:0] data_mem__recv_raddr__rdy;
	wire [6:0] data_mem__recv_raddr__val;
	wire [55:0] data_mem__recv_waddr__msg;
	wire [6:0] data_mem__recv_waddr__rdy;
	wire [6:0] data_mem__recv_waddr__val;
	wire [132:0] data_mem__recv_wdata__msg;
	wire [6:0] data_mem__recv_wdata__rdy;
	wire [6:0] data_mem__recv_wdata__val;
	wire [132:0] data_mem__send_rdata__msg;
	wire [6:0] data_mem__send_rdata__rdy;
	wire [6:0] data_mem__send_rdata__val;
	wire [208:0] data_mem__send_to_noc_load_request_pkt__msg;
	wire [0:0] data_mem__send_to_noc_load_request_pkt__rdy;
	wire [0:0] data_mem__send_to_noc_load_request_pkt__val;
	wire [208:0] data_mem__send_to_noc_load_response_pkt__msg;
	wire [0:0] data_mem__send_to_noc_load_response_pkt__rdy;
	wire [0:0] data_mem__send_to_noc_load_response_pkt__val;
	wire [208:0] data_mem__send_to_noc_store_pkt__msg;
	wire [0:0] data_mem__send_to_noc_store_pkt__rdy;
	wire [0:0] data_mem__send_to_noc_store_pkt__val;
	DataMemControllerRTL__ad64bb8353c10107 data_mem(
		.address_lower(data_mem__address_lower),
		.address_upper(data_mem__address_upper),
		.cgra_id(data_mem__cgra_id),
		.clk(data_mem__clk),
		.reset(data_mem__reset),
		.recv_from_noc_load_request__msg(data_mem__recv_from_noc_load_request__msg),
		.recv_from_noc_load_request__rdy(data_mem__recv_from_noc_load_request__rdy),
		.recv_from_noc_load_request__val(data_mem__recv_from_noc_load_request__val),
		.recv_from_noc_load_response_pkt__msg(data_mem__recv_from_noc_load_response_pkt__msg),
		.recv_from_noc_load_response_pkt__rdy(data_mem__recv_from_noc_load_response_pkt__rdy),
		.recv_from_noc_load_response_pkt__val(data_mem__recv_from_noc_load_response_pkt__val),
		.recv_from_noc_store_request__msg(data_mem__recv_from_noc_store_request__msg),
		.recv_from_noc_store_request__rdy(data_mem__recv_from_noc_store_request__rdy),
		.recv_from_noc_store_request__val(data_mem__recv_from_noc_store_request__val),
		.recv_raddr__msg(data_mem__recv_raddr__msg),
		.recv_raddr__rdy(data_mem__recv_raddr__rdy),
		.recv_raddr__val(data_mem__recv_raddr__val),
		.recv_waddr__msg(data_mem__recv_waddr__msg),
		.recv_waddr__rdy(data_mem__recv_waddr__rdy),
		.recv_waddr__val(data_mem__recv_waddr__val),
		.recv_wdata__msg(data_mem__recv_wdata__msg),
		.recv_wdata__rdy(data_mem__recv_wdata__rdy),
		.recv_wdata__val(data_mem__recv_wdata__val),
		.send_rdata__msg(data_mem__send_rdata__msg),
		.send_rdata__rdy(data_mem__send_rdata__rdy),
		.send_rdata__val(data_mem__send_rdata__val),
		.send_to_noc_load_request_pkt__msg(data_mem__send_to_noc_load_request_pkt__msg),
		.send_to_noc_load_request_pkt__rdy(data_mem__send_to_noc_load_request_pkt__rdy),
		.send_to_noc_load_request_pkt__val(data_mem__send_to_noc_load_request_pkt__val),
		.send_to_noc_load_response_pkt__msg(data_mem__send_to_noc_load_response_pkt__msg),
		.send_to_noc_load_response_pkt__rdy(data_mem__send_to_noc_load_response_pkt__rdy),
		.send_to_noc_load_response_pkt__val(data_mem__send_to_noc_load_response_pkt__val),
		.send_to_noc_store_pkt__msg(data_mem__send_to_noc_store_pkt__msg),
		.send_to_noc_store_pkt__rdy(data_mem__send_to_noc_store_pkt__rdy),
		.send_to_noc_store_pkt__val(data_mem__send_to_noc_store_pkt__val)
	);
	wire [0:0] tile__cgra_id [0:15];
	wire [0:0] tile__clk [0:15];
	wire [0:0] tile__reset [0:15];
	wire [4:0] tile__tile_id [0:15];
	wire [18:0] tile__from_mem_rdata__msg [0:15];
	wire [0:0] tile__from_mem_rdata__rdy [0:15];
	wire [0:0] tile__from_mem_rdata__val [0:15];
	wire [151:0] tile__recv_data__msg [0:15];
	wire [7:0] tile__recv_data__rdy [0:15];
	wire [7:0] tile__recv_data__val [0:15];
	wire [204:0] tile__recv_from_controller_pkt__msg [0:15];
	wire [0:0] tile__recv_from_controller_pkt__rdy [0:15];
	wire [0:0] tile__recv_from_controller_pkt__val [0:15];
	wire [151:0] tile__send_data__msg [0:15];
	wire [7:0] tile__send_data__rdy [0:15];
	wire [7:0] tile__send_data__val [0:15];
	wire [204:0] tile__send_to_controller_pkt__msg [0:15];
	wire [0:0] tile__send_to_controller_pkt__rdy [0:15];
	wire [0:0] tile__send_to_controller_pkt__val [0:15];
	wire [7:0] tile__to_mem_raddr__msg [0:15];
	wire [0:0] tile__to_mem_raddr__rdy [0:15];
	wire [0:0] tile__to_mem_raddr__val [0:15];
	wire [7:0] tile__to_mem_waddr__msg [0:15];
	wire [0:0] tile__to_mem_waddr__rdy [0:15];
	wire [0:0] tile__to_mem_waddr__val [0:15];
	wire [18:0] tile__to_mem_wdata__msg [0:15];
	wire [0:0] tile__to_mem_wdata__rdy [0:15];
	wire [0:0] tile__to_mem_wdata__val [0:15];
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__0(
		.cgra_id(tile__cgra_id[0]),
		.clk(tile__clk[0]),
		.reset(tile__reset[0]),
		.tile_id(tile__tile_id[0]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[0]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[0]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[0]),
		.recv_data__msg(tile__recv_data__msg[0]),
		.recv_data__rdy(tile__recv_data__rdy[0]),
		.recv_data__val(tile__recv_data__val[0]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[0]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[0]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[0]),
		.send_data__msg(tile__send_data__msg[0]),
		.send_data__rdy(tile__send_data__rdy[0]),
		.send_data__val(tile__send_data__val[0]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[0]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[0]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[0]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[0]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[0]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[0]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[0]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[0]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[0]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[0]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[0]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[0])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__1(
		.cgra_id(tile__cgra_id[1]),
		.clk(tile__clk[1]),
		.reset(tile__reset[1]),
		.tile_id(tile__tile_id[1]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[1]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[1]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[1]),
		.recv_data__msg(tile__recv_data__msg[1]),
		.recv_data__rdy(tile__recv_data__rdy[1]),
		.recv_data__val(tile__recv_data__val[1]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[1]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[1]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[1]),
		.send_data__msg(tile__send_data__msg[1]),
		.send_data__rdy(tile__send_data__rdy[1]),
		.send_data__val(tile__send_data__val[1]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[1]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[1]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[1]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[1]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[1]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[1]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[1]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[1]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[1]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[1]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[1]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[1])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__2(
		.cgra_id(tile__cgra_id[2]),
		.clk(tile__clk[2]),
		.reset(tile__reset[2]),
		.tile_id(tile__tile_id[2]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[2]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[2]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[2]),
		.recv_data__msg(tile__recv_data__msg[2]),
		.recv_data__rdy(tile__recv_data__rdy[2]),
		.recv_data__val(tile__recv_data__val[2]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[2]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[2]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[2]),
		.send_data__msg(tile__send_data__msg[2]),
		.send_data__rdy(tile__send_data__rdy[2]),
		.send_data__val(tile__send_data__val[2]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[2]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[2]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[2]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[2]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[2]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[2]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[2]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[2]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[2]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[2]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[2]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[2])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__3(
		.cgra_id(tile__cgra_id[3]),
		.clk(tile__clk[3]),
		.reset(tile__reset[3]),
		.tile_id(tile__tile_id[3]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[3]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[3]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[3]),
		.recv_data__msg(tile__recv_data__msg[3]),
		.recv_data__rdy(tile__recv_data__rdy[3]),
		.recv_data__val(tile__recv_data__val[3]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[3]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[3]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[3]),
		.send_data__msg(tile__send_data__msg[3]),
		.send_data__rdy(tile__send_data__rdy[3]),
		.send_data__val(tile__send_data__val[3]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[3]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[3]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[3]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[3]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[3]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[3]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[3]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[3]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[3]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[3]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[3]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[3])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__4(
		.cgra_id(tile__cgra_id[4]),
		.clk(tile__clk[4]),
		.reset(tile__reset[4]),
		.tile_id(tile__tile_id[4]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[4]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[4]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[4]),
		.recv_data__msg(tile__recv_data__msg[4]),
		.recv_data__rdy(tile__recv_data__rdy[4]),
		.recv_data__val(tile__recv_data__val[4]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[4]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[4]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[4]),
		.send_data__msg(tile__send_data__msg[4]),
		.send_data__rdy(tile__send_data__rdy[4]),
		.send_data__val(tile__send_data__val[4]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[4]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[4]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[4]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[4]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[4]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[4]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[4]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[4]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[4]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[4]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[4]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[4])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__5(
		.cgra_id(tile__cgra_id[5]),
		.clk(tile__clk[5]),
		.reset(tile__reset[5]),
		.tile_id(tile__tile_id[5]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[5]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[5]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[5]),
		.recv_data__msg(tile__recv_data__msg[5]),
		.recv_data__rdy(tile__recv_data__rdy[5]),
		.recv_data__val(tile__recv_data__val[5]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[5]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[5]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[5]),
		.send_data__msg(tile__send_data__msg[5]),
		.send_data__rdy(tile__send_data__rdy[5]),
		.send_data__val(tile__send_data__val[5]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[5]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[5]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[5]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[5]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[5]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[5]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[5]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[5]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[5]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[5]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[5]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[5])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__6(
		.cgra_id(tile__cgra_id[6]),
		.clk(tile__clk[6]),
		.reset(tile__reset[6]),
		.tile_id(tile__tile_id[6]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[6]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[6]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[6]),
		.recv_data__msg(tile__recv_data__msg[6]),
		.recv_data__rdy(tile__recv_data__rdy[6]),
		.recv_data__val(tile__recv_data__val[6]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[6]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[6]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[6]),
		.send_data__msg(tile__send_data__msg[6]),
		.send_data__rdy(tile__send_data__rdy[6]),
		.send_data__val(tile__send_data__val[6]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[6]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[6]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[6]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[6]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[6]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[6]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[6]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[6]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[6]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[6]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[6]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[6])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__7(
		.cgra_id(tile__cgra_id[7]),
		.clk(tile__clk[7]),
		.reset(tile__reset[7]),
		.tile_id(tile__tile_id[7]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[7]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[7]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[7]),
		.recv_data__msg(tile__recv_data__msg[7]),
		.recv_data__rdy(tile__recv_data__rdy[7]),
		.recv_data__val(tile__recv_data__val[7]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[7]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[7]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[7]),
		.send_data__msg(tile__send_data__msg[7]),
		.send_data__rdy(tile__send_data__rdy[7]),
		.send_data__val(tile__send_data__val[7]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[7]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[7]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[7]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[7]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[7]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[7]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[7]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[7]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[7]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[7]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[7]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[7])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__8(
		.cgra_id(tile__cgra_id[8]),
		.clk(tile__clk[8]),
		.reset(tile__reset[8]),
		.tile_id(tile__tile_id[8]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[8]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[8]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[8]),
		.recv_data__msg(tile__recv_data__msg[8]),
		.recv_data__rdy(tile__recv_data__rdy[8]),
		.recv_data__val(tile__recv_data__val[8]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[8]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[8]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[8]),
		.send_data__msg(tile__send_data__msg[8]),
		.send_data__rdy(tile__send_data__rdy[8]),
		.send_data__val(tile__send_data__val[8]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[8]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[8]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[8]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[8]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[8]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[8]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[8]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[8]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[8]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[8]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[8]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[8])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__9(
		.cgra_id(tile__cgra_id[9]),
		.clk(tile__clk[9]),
		.reset(tile__reset[9]),
		.tile_id(tile__tile_id[9]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[9]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[9]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[9]),
		.recv_data__msg(tile__recv_data__msg[9]),
		.recv_data__rdy(tile__recv_data__rdy[9]),
		.recv_data__val(tile__recv_data__val[9]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[9]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[9]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[9]),
		.send_data__msg(tile__send_data__msg[9]),
		.send_data__rdy(tile__send_data__rdy[9]),
		.send_data__val(tile__send_data__val[9]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[9]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[9]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[9]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[9]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[9]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[9]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[9]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[9]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[9]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[9]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[9]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[9])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__10(
		.cgra_id(tile__cgra_id[10]),
		.clk(tile__clk[10]),
		.reset(tile__reset[10]),
		.tile_id(tile__tile_id[10]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[10]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[10]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[10]),
		.recv_data__msg(tile__recv_data__msg[10]),
		.recv_data__rdy(tile__recv_data__rdy[10]),
		.recv_data__val(tile__recv_data__val[10]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[10]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[10]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[10]),
		.send_data__msg(tile__send_data__msg[10]),
		.send_data__rdy(tile__send_data__rdy[10]),
		.send_data__val(tile__send_data__val[10]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[10]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[10]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[10]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[10]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[10]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[10]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[10]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[10]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[10]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[10]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[10]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[10])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__11(
		.cgra_id(tile__cgra_id[11]),
		.clk(tile__clk[11]),
		.reset(tile__reset[11]),
		.tile_id(tile__tile_id[11]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[11]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[11]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[11]),
		.recv_data__msg(tile__recv_data__msg[11]),
		.recv_data__rdy(tile__recv_data__rdy[11]),
		.recv_data__val(tile__recv_data__val[11]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[11]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[11]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[11]),
		.send_data__msg(tile__send_data__msg[11]),
		.send_data__rdy(tile__send_data__rdy[11]),
		.send_data__val(tile__send_data__val[11]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[11]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[11]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[11]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[11]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[11]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[11]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[11]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[11]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[11]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[11]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[11]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[11])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__12(
		.cgra_id(tile__cgra_id[12]),
		.clk(tile__clk[12]),
		.reset(tile__reset[12]),
		.tile_id(tile__tile_id[12]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[12]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[12]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[12]),
		.recv_data__msg(tile__recv_data__msg[12]),
		.recv_data__rdy(tile__recv_data__rdy[12]),
		.recv_data__val(tile__recv_data__val[12]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[12]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[12]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[12]),
		.send_data__msg(tile__send_data__msg[12]),
		.send_data__rdy(tile__send_data__rdy[12]),
		.send_data__val(tile__send_data__val[12]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[12]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[12]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[12]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[12]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[12]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[12]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[12]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[12]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[12]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[12]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[12]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[12])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__13(
		.cgra_id(tile__cgra_id[13]),
		.clk(tile__clk[13]),
		.reset(tile__reset[13]),
		.tile_id(tile__tile_id[13]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[13]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[13]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[13]),
		.recv_data__msg(tile__recv_data__msg[13]),
		.recv_data__rdy(tile__recv_data__rdy[13]),
		.recv_data__val(tile__recv_data__val[13]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[13]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[13]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[13]),
		.send_data__msg(tile__send_data__msg[13]),
		.send_data__rdy(tile__send_data__rdy[13]),
		.send_data__val(tile__send_data__val[13]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[13]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[13]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[13]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[13]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[13]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[13]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[13]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[13]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[13]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[13]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[13]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[13])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__14(
		.cgra_id(tile__cgra_id[14]),
		.clk(tile__clk[14]),
		.reset(tile__reset[14]),
		.tile_id(tile__tile_id[14]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[14]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[14]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[14]),
		.recv_data__msg(tile__recv_data__msg[14]),
		.recv_data__rdy(tile__recv_data__rdy[14]),
		.recv_data__val(tile__recv_data__val[14]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[14]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[14]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[14]),
		.send_data__msg(tile__send_data__msg[14]),
		.send_data__rdy(tile__send_data__rdy[14]),
		.send_data__val(tile__send_data__val[14]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[14]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[14]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[14]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[14]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[14]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[14]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[14]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[14]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[14]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[14]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[14]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[14])
	);
	TileMultiTemplateRTL__7e255c8d70ec18fb tile__15(
		.cgra_id(tile__cgra_id[15]),
		.clk(tile__clk[15]),
		.reset(tile__reset[15]),
		.tile_id(tile__tile_id[15]),
		.from_mem_rdata__msg(tile__from_mem_rdata__msg[15]),
		.from_mem_rdata__rdy(tile__from_mem_rdata__rdy[15]),
		.from_mem_rdata__val(tile__from_mem_rdata__val[15]),
		.recv_data__msg(tile__recv_data__msg[15]),
		.recv_data__rdy(tile__recv_data__rdy[15]),
		.recv_data__val(tile__recv_data__val[15]),
		.recv_from_controller_pkt__msg(tile__recv_from_controller_pkt__msg[15]),
		.recv_from_controller_pkt__rdy(tile__recv_from_controller_pkt__rdy[15]),
		.recv_from_controller_pkt__val(tile__recv_from_controller_pkt__val[15]),
		.send_data__msg(tile__send_data__msg[15]),
		.send_data__rdy(tile__send_data__rdy[15]),
		.send_data__val(tile__send_data__val[15]),
		.send_to_controller_pkt__msg(tile__send_to_controller_pkt__msg[15]),
		.send_to_controller_pkt__rdy(tile__send_to_controller_pkt__rdy[15]),
		.send_to_controller_pkt__val(tile__send_to_controller_pkt__val[15]),
		.to_mem_raddr__msg(tile__to_mem_raddr__msg[15]),
		.to_mem_raddr__rdy(tile__to_mem_raddr__rdy[15]),
		.to_mem_raddr__val(tile__to_mem_raddr__val[15]),
		.to_mem_waddr__msg(tile__to_mem_waddr__msg[15]),
		.to_mem_waddr__rdy(tile__to_mem_waddr__rdy[15]),
		.to_mem_waddr__val(tile__to_mem_waddr__val[15]),
		.to_mem_wdata__msg(tile__to_mem_wdata__msg[15]),
		.to_mem_wdata__rdy(tile__to_mem_wdata__rdy[15]),
		.to_mem_wdata__val(tile__to_mem_wdata__val[15])
	);
	assign tile__clk[0] = clk;
	assign tile__reset[0] = reset;
	assign tile__clk[1] = clk;
	assign tile__reset[1] = reset;
	assign tile__clk[2] = clk;
	assign tile__reset[2] = reset;
	assign tile__clk[3] = clk;
	assign tile__reset[3] = reset;
	assign tile__clk[4] = clk;
	assign tile__reset[4] = reset;
	assign tile__clk[5] = clk;
	assign tile__reset[5] = reset;
	assign tile__clk[6] = clk;
	assign tile__reset[6] = reset;
	assign tile__clk[7] = clk;
	assign tile__reset[7] = reset;
	assign tile__clk[8] = clk;
	assign tile__reset[8] = reset;
	assign tile__clk[9] = clk;
	assign tile__reset[9] = reset;
	assign tile__clk[10] = clk;
	assign tile__reset[10] = reset;
	assign tile__clk[11] = clk;
	assign tile__reset[11] = reset;
	assign tile__clk[12] = clk;
	assign tile__reset[12] = reset;
	assign tile__clk[13] = clk;
	assign tile__reset[13] = reset;
	assign tile__clk[14] = clk;
	assign tile__reset[14] = reset;
	assign tile__clk[15] = clk;
	assign tile__reset[15] = reset;
	assign data_mem__clk = clk;
	assign data_mem__reset = reset;
	assign controller__clk = clk;
	assign controller__reset = reset;
	assign ctrl_ring__clk = clk;
	assign ctrl_ring__reset = reset;
	assign controller__cgra_id = cgra_id;
	assign data_mem__cgra_id = cgra_id;
	assign data_mem__address_lower = address_lower;
	assign data_mem__address_upper = address_upper;
	assign data_mem__recv_from_noc_load_request__msg = controller__send_to_mem_load_request__msg;
	assign controller__send_to_mem_load_request__rdy = data_mem__recv_from_noc_load_request__rdy;
	assign data_mem__recv_from_noc_load_request__val = controller__send_to_mem_load_request__val;
	assign data_mem__recv_from_noc_store_request__msg = controller__send_to_mem_store_request__msg;
	assign controller__send_to_mem_store_request__rdy = data_mem__recv_from_noc_store_request__rdy;
	assign data_mem__recv_from_noc_store_request__val = controller__send_to_mem_store_request__val;
	assign data_mem__recv_from_noc_load_response_pkt__msg = controller__send_to_tile_load_response__msg;
	assign controller__send_to_tile_load_response__rdy = data_mem__recv_from_noc_load_response_pkt__rdy;
	assign data_mem__recv_from_noc_load_response_pkt__val = controller__send_to_tile_load_response__val;
	assign controller__recv_from_tile_load_request_pkt__msg = data_mem__send_to_noc_load_request_pkt__msg;
	assign data_mem__send_to_noc_load_request_pkt__rdy = controller__recv_from_tile_load_request_pkt__rdy;
	assign controller__recv_from_tile_load_request_pkt__val = data_mem__send_to_noc_load_request_pkt__val;
	assign controller__recv_from_tile_load_response_pkt__msg = data_mem__send_to_noc_load_response_pkt__msg;
	assign data_mem__send_to_noc_load_response_pkt__rdy = controller__recv_from_tile_load_response_pkt__rdy;
	assign controller__recv_from_tile_load_response_pkt__val = data_mem__send_to_noc_load_response_pkt__val;
	assign controller__recv_from_tile_store_request_pkt__msg = data_mem__send_to_noc_store_pkt__msg;
	assign data_mem__send_to_noc_store_pkt__rdy = controller__recv_from_tile_store_request_pkt__rdy;
	assign controller__recv_from_tile_store_request_pkt__val = data_mem__send_to_noc_store_pkt__val;
	assign bypass_queue__clk = clk;
	assign bypass_queue__reset = reset;
	assign controller__recv_from_inter_cgra_noc__msg = bypass_queue__send__msg;
	assign bypass_queue__send__rdy = controller__recv_from_inter_cgra_noc__rdy;
	assign controller__recv_from_inter_cgra_noc__val = bypass_queue__send__val;
	assign bypass_queue__recv__msg = controller__send_to_inter_cgra_noc__msg;
	assign controller__send_to_inter_cgra_noc__rdy = bypass_queue__recv__rdy;
	assign bypass_queue__recv__val = controller__send_to_inter_cgra_noc__val;
	assign controller__recv_from_cpu_pkt__msg = recv_from_cpu_pkt__msg;
	assign recv_from_cpu_pkt__rdy = controller__recv_from_cpu_pkt__rdy;
	assign controller__recv_from_cpu_pkt__val = recv_from_cpu_pkt__val;
	assign send_to_cpu_pkt__msg = controller__send_to_cpu_pkt__msg;
	assign controller__send_to_cpu_pkt__rdy = send_to_cpu_pkt__rdy;
	assign send_to_cpu_pkt__val = controller__send_to_cpu_pkt__val;
	assign tile__tile_id[0] = 5'd0;
	assign tile__cgra_id[0] = cgra_id;
	assign tile__tile_id[1] = 5'd1;
	assign tile__cgra_id[1] = cgra_id;
	assign tile__tile_id[2] = 5'd2;
	assign tile__cgra_id[2] = cgra_id;
	assign tile__tile_id[3] = 5'd3;
	assign tile__cgra_id[3] = cgra_id;
	assign tile__tile_id[4] = 5'd4;
	assign tile__cgra_id[4] = cgra_id;
	assign tile__tile_id[5] = 5'd5;
	assign tile__cgra_id[5] = cgra_id;
	assign tile__tile_id[6] = 5'd6;
	assign tile__cgra_id[6] = cgra_id;
	assign tile__tile_id[7] = 5'd7;
	assign tile__cgra_id[7] = cgra_id;
	assign tile__tile_id[8] = 5'd8;
	assign tile__cgra_id[8] = cgra_id;
	assign tile__tile_id[9] = 5'd9;
	assign tile__cgra_id[9] = cgra_id;
	assign tile__tile_id[10] = 5'd10;
	assign tile__cgra_id[10] = cgra_id;
	assign tile__tile_id[11] = 5'd11;
	assign tile__cgra_id[11] = cgra_id;
	assign tile__tile_id[12] = 5'd12;
	assign tile__cgra_id[12] = cgra_id;
	assign tile__tile_id[13] = 5'd13;
	assign tile__cgra_id[13] = cgra_id;
	assign tile__tile_id[14] = 5'd14;
	assign tile__cgra_id[14] = cgra_id;
	assign tile__tile_id[15] = 5'd15;
	assign tile__cgra_id[15] = cgra_id;
	assign tile__recv_from_controller_pkt__msg[0] = ctrl_ring__send__msg[3280+:205];
	assign ctrl_ring__send__rdy[16+:1] = tile__recv_from_controller_pkt__rdy[0];
	assign tile__recv_from_controller_pkt__val[0] = ctrl_ring__send__val[16+:1];
	assign ctrl_ring__recv__msg[3280+:205] = tile__send_to_controller_pkt__msg[0];
	assign tile__send_to_controller_pkt__rdy[0] = ctrl_ring__recv__rdy[16+:1];
	assign ctrl_ring__recv__val[16+:1] = tile__send_to_controller_pkt__val[0];
	assign tile__recv_from_controller_pkt__msg[1] = ctrl_ring__send__msg[3075+:205];
	assign ctrl_ring__send__rdy[15+:1] = tile__recv_from_controller_pkt__rdy[1];
	assign tile__recv_from_controller_pkt__val[1] = ctrl_ring__send__val[15+:1];
	assign ctrl_ring__recv__msg[3075+:205] = tile__send_to_controller_pkt__msg[1];
	assign tile__send_to_controller_pkt__rdy[1] = ctrl_ring__recv__rdy[15+:1];
	assign ctrl_ring__recv__val[15+:1] = tile__send_to_controller_pkt__val[1];
	assign tile__recv_from_controller_pkt__msg[2] = ctrl_ring__send__msg[2870+:205];
	assign ctrl_ring__send__rdy[14+:1] = tile__recv_from_controller_pkt__rdy[2];
	assign tile__recv_from_controller_pkt__val[2] = ctrl_ring__send__val[14+:1];
	assign ctrl_ring__recv__msg[2870+:205] = tile__send_to_controller_pkt__msg[2];
	assign tile__send_to_controller_pkt__rdy[2] = ctrl_ring__recv__rdy[14+:1];
	assign ctrl_ring__recv__val[14+:1] = tile__send_to_controller_pkt__val[2];
	assign tile__recv_from_controller_pkt__msg[3] = ctrl_ring__send__msg[2665+:205];
	assign ctrl_ring__send__rdy[13+:1] = tile__recv_from_controller_pkt__rdy[3];
	assign tile__recv_from_controller_pkt__val[3] = ctrl_ring__send__val[13+:1];
	assign ctrl_ring__recv__msg[2665+:205] = tile__send_to_controller_pkt__msg[3];
	assign tile__send_to_controller_pkt__rdy[3] = ctrl_ring__recv__rdy[13+:1];
	assign ctrl_ring__recv__val[13+:1] = tile__send_to_controller_pkt__val[3];
	assign tile__recv_from_controller_pkt__msg[4] = ctrl_ring__send__msg[2460+:205];
	assign ctrl_ring__send__rdy[12+:1] = tile__recv_from_controller_pkt__rdy[4];
	assign tile__recv_from_controller_pkt__val[4] = ctrl_ring__send__val[12+:1];
	assign ctrl_ring__recv__msg[2460+:205] = tile__send_to_controller_pkt__msg[4];
	assign tile__send_to_controller_pkt__rdy[4] = ctrl_ring__recv__rdy[12+:1];
	assign ctrl_ring__recv__val[12+:1] = tile__send_to_controller_pkt__val[4];
	assign tile__recv_from_controller_pkt__msg[5] = ctrl_ring__send__msg[2255+:205];
	assign ctrl_ring__send__rdy[11+:1] = tile__recv_from_controller_pkt__rdy[5];
	assign tile__recv_from_controller_pkt__val[5] = ctrl_ring__send__val[11+:1];
	assign ctrl_ring__recv__msg[2255+:205] = tile__send_to_controller_pkt__msg[5];
	assign tile__send_to_controller_pkt__rdy[5] = ctrl_ring__recv__rdy[11+:1];
	assign ctrl_ring__recv__val[11+:1] = tile__send_to_controller_pkt__val[5];
	assign tile__recv_from_controller_pkt__msg[6] = ctrl_ring__send__msg[2050+:205];
	assign ctrl_ring__send__rdy[10+:1] = tile__recv_from_controller_pkt__rdy[6];
	assign tile__recv_from_controller_pkt__val[6] = ctrl_ring__send__val[10+:1];
	assign ctrl_ring__recv__msg[2050+:205] = tile__send_to_controller_pkt__msg[6];
	assign tile__send_to_controller_pkt__rdy[6] = ctrl_ring__recv__rdy[10+:1];
	assign ctrl_ring__recv__val[10+:1] = tile__send_to_controller_pkt__val[6];
	assign tile__recv_from_controller_pkt__msg[7] = ctrl_ring__send__msg[1845+:205];
	assign ctrl_ring__send__rdy[9+:1] = tile__recv_from_controller_pkt__rdy[7];
	assign tile__recv_from_controller_pkt__val[7] = ctrl_ring__send__val[9+:1];
	assign ctrl_ring__recv__msg[1845+:205] = tile__send_to_controller_pkt__msg[7];
	assign tile__send_to_controller_pkt__rdy[7] = ctrl_ring__recv__rdy[9+:1];
	assign ctrl_ring__recv__val[9+:1] = tile__send_to_controller_pkt__val[7];
	assign tile__recv_from_controller_pkt__msg[8] = ctrl_ring__send__msg[1640+:205];
	assign ctrl_ring__send__rdy[8+:1] = tile__recv_from_controller_pkt__rdy[8];
	assign tile__recv_from_controller_pkt__val[8] = ctrl_ring__send__val[8+:1];
	assign ctrl_ring__recv__msg[1640+:205] = tile__send_to_controller_pkt__msg[8];
	assign tile__send_to_controller_pkt__rdy[8] = ctrl_ring__recv__rdy[8+:1];
	assign ctrl_ring__recv__val[8+:1] = tile__send_to_controller_pkt__val[8];
	assign tile__recv_from_controller_pkt__msg[9] = ctrl_ring__send__msg[1435+:205];
	assign ctrl_ring__send__rdy[7+:1] = tile__recv_from_controller_pkt__rdy[9];
	assign tile__recv_from_controller_pkt__val[9] = ctrl_ring__send__val[7+:1];
	assign ctrl_ring__recv__msg[1435+:205] = tile__send_to_controller_pkt__msg[9];
	assign tile__send_to_controller_pkt__rdy[9] = ctrl_ring__recv__rdy[7+:1];
	assign ctrl_ring__recv__val[7+:1] = tile__send_to_controller_pkt__val[9];
	assign tile__recv_from_controller_pkt__msg[10] = ctrl_ring__send__msg[1230+:205];
	assign ctrl_ring__send__rdy[6+:1] = tile__recv_from_controller_pkt__rdy[10];
	assign tile__recv_from_controller_pkt__val[10] = ctrl_ring__send__val[6+:1];
	assign ctrl_ring__recv__msg[1230+:205] = tile__send_to_controller_pkt__msg[10];
	assign tile__send_to_controller_pkt__rdy[10] = ctrl_ring__recv__rdy[6+:1];
	assign ctrl_ring__recv__val[6+:1] = tile__send_to_controller_pkt__val[10];
	assign tile__recv_from_controller_pkt__msg[11] = ctrl_ring__send__msg[1025+:205];
	assign ctrl_ring__send__rdy[5+:1] = tile__recv_from_controller_pkt__rdy[11];
	assign tile__recv_from_controller_pkt__val[11] = ctrl_ring__send__val[5+:1];
	assign ctrl_ring__recv__msg[1025+:205] = tile__send_to_controller_pkt__msg[11];
	assign tile__send_to_controller_pkt__rdy[11] = ctrl_ring__recv__rdy[5+:1];
	assign ctrl_ring__recv__val[5+:1] = tile__send_to_controller_pkt__val[11];
	assign tile__recv_from_controller_pkt__msg[12] = ctrl_ring__send__msg[820+:205];
	assign ctrl_ring__send__rdy[4+:1] = tile__recv_from_controller_pkt__rdy[12];
	assign tile__recv_from_controller_pkt__val[12] = ctrl_ring__send__val[4+:1];
	assign ctrl_ring__recv__msg[820+:205] = tile__send_to_controller_pkt__msg[12];
	assign tile__send_to_controller_pkt__rdy[12] = ctrl_ring__recv__rdy[4+:1];
	assign ctrl_ring__recv__val[4+:1] = tile__send_to_controller_pkt__val[12];
	assign tile__recv_from_controller_pkt__msg[13] = ctrl_ring__send__msg[615+:205];
	assign ctrl_ring__send__rdy[3+:1] = tile__recv_from_controller_pkt__rdy[13];
	assign tile__recv_from_controller_pkt__val[13] = ctrl_ring__send__val[3+:1];
	assign ctrl_ring__recv__msg[615+:205] = tile__send_to_controller_pkt__msg[13];
	assign tile__send_to_controller_pkt__rdy[13] = ctrl_ring__recv__rdy[3+:1];
	assign ctrl_ring__recv__val[3+:1] = tile__send_to_controller_pkt__val[13];
	assign tile__recv_from_controller_pkt__msg[14] = ctrl_ring__send__msg[410+:205];
	assign ctrl_ring__send__rdy[2+:1] = tile__recv_from_controller_pkt__rdy[14];
	assign tile__recv_from_controller_pkt__val[14] = ctrl_ring__send__val[2+:1];
	assign ctrl_ring__recv__msg[410+:205] = tile__send_to_controller_pkt__msg[14];
	assign tile__send_to_controller_pkt__rdy[14] = ctrl_ring__recv__rdy[2+:1];
	assign ctrl_ring__recv__val[2+:1] = tile__send_to_controller_pkt__val[14];
	assign tile__recv_from_controller_pkt__msg[15] = ctrl_ring__send__msg[205+:205];
	assign ctrl_ring__send__rdy[1+:1] = tile__recv_from_controller_pkt__rdy[15];
	assign tile__recv_from_controller_pkt__val[15] = ctrl_ring__send__val[1+:1];
	assign ctrl_ring__recv__msg[205+:205] = tile__send_to_controller_pkt__msg[15];
	assign tile__send_to_controller_pkt__rdy[15] = ctrl_ring__recv__rdy[1+:1];
	assign ctrl_ring__recv__val[1+:1] = tile__send_to_controller_pkt__val[15];
	assign ctrl_ring__recv__msg[0+:205] = controller__send_to_ctrl_ring_pkt__msg;
	assign controller__send_to_ctrl_ring_pkt__rdy = ctrl_ring__recv__rdy[0+:1];
	assign ctrl_ring__recv__val[0+:1] = controller__send_to_ctrl_ring_pkt__val;
	assign controller__recv_from_ctrl_ring_pkt__msg = ctrl_ring__send__msg[0+:205];
	assign ctrl_ring__send__rdy[0+:1] = controller__recv_from_ctrl_ring_pkt__rdy;
	assign controller__recv_from_ctrl_ring_pkt__val = ctrl_ring__send__val[0+:1];
	assign tile__recv_data__msg[4][114+:19] = tile__send_data__msg[0][133+:19];
	assign tile__send_data__rdy[0][7+:1] = tile__recv_data__rdy[4][6+:1];
	assign tile__recv_data__val[4][6+:1] = tile__send_data__val[0][7+:1];
	assign tile__recv_data__msg[1][95+:19] = tile__send_data__msg[0][76+:19];
	assign tile__send_data__rdy[0][4+:1] = tile__recv_data__rdy[1][5+:1];
	assign tile__recv_data__val[1][5+:1] = tile__send_data__val[0][4+:1];
	assign tile__recv_data__msg[5][0+:19] = tile__send_data__msg[0][38+:19];
	assign tile__send_data__rdy[0][2+:1] = tile__recv_data__rdy[5][0+:1];
	assign tile__recv_data__val[5][0+:1] = tile__send_data__val[0][2+:1];
	assign tile__recv_data__msg[0][38+:19] = tile__send_data__msg[5][0+:19];
	assign tile__send_data__rdy[5][0+:1] = tile__recv_data__rdy[0][2+:1];
	assign tile__recv_data__val[0][2+:1] = tile__send_data__val[5][0+:1];
	assign tile__send_data__rdy[0][0+:1] = 1'd0;
	assign tile__recv_data__val[0][0+:1] = 1'd0;
	assign tile__recv_data__msg[0][0+:19] = 19'h00000;
	assign tile__send_data__rdy[0][1+:1] = 1'd0;
	assign tile__recv_data__val[0][1+:1] = 1'd0;
	assign tile__recv_data__msg[0][19+:19] = 19'h00000;
	assign tile__send_data__rdy[0][3+:1] = 1'd0;
	assign tile__recv_data__val[0][3+:1] = 1'd0;
	assign tile__recv_data__msg[0][57+:19] = 19'h00000;
	assign tile__send_data__rdy[0][6+:1] = 1'd0;
	assign tile__recv_data__val[0][6+:1] = 1'd0;
	assign tile__recv_data__msg[0][114+:19] = 19'h00000;
	assign tile__send_data__rdy[0][5+:1] = 1'd0;
	assign tile__recv_data__val[0][5+:1] = 1'd0;
	assign tile__recv_data__msg[0][95+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[48+:8] = tile__to_mem_raddr__msg[0];
	assign tile__to_mem_raddr__rdy[0] = data_mem__recv_raddr__rdy[6+:1];
	assign data_mem__recv_raddr__val[6+:1] = tile__to_mem_raddr__val[0];
	assign tile__from_mem_rdata__msg[0] = data_mem__send_rdata__msg[114+:19];
	assign data_mem__send_rdata__rdy[6+:1] = tile__from_mem_rdata__rdy[0];
	assign tile__from_mem_rdata__val[0] = data_mem__send_rdata__val[6+:1];
	assign data_mem__recv_waddr__msg[48+:8] = tile__to_mem_waddr__msg[0];
	assign tile__to_mem_waddr__rdy[0] = data_mem__recv_waddr__rdy[6+:1];
	assign data_mem__recv_waddr__val[6+:1] = tile__to_mem_waddr__val[0];
	assign data_mem__recv_wdata__msg[114+:19] = tile__to_mem_wdata__msg[0];
	assign tile__to_mem_wdata__rdy[0] = data_mem__recv_wdata__rdy[6+:1];
	assign data_mem__recv_wdata__val[6+:1] = tile__to_mem_wdata__val[0];
	assign tile__recv_data__msg[5][114+:19] = tile__send_data__msg[1][133+:19];
	assign tile__send_data__rdy[1][7+:1] = tile__recv_data__rdy[5][6+:1];
	assign tile__recv_data__val[5][6+:1] = tile__send_data__val[1][7+:1];
	assign tile__recv_data__msg[0][76+:19] = tile__send_data__msg[1][95+:19];
	assign tile__send_data__rdy[1][5+:1] = tile__recv_data__rdy[0][4+:1];
	assign tile__recv_data__val[0][4+:1] = tile__send_data__val[1][5+:1];
	assign tile__recv_data__msg[2][95+:19] = tile__send_data__msg[1][76+:19];
	assign tile__send_data__rdy[1][4+:1] = tile__recv_data__rdy[2][5+:1];
	assign tile__recv_data__val[2][5+:1] = tile__send_data__val[1][4+:1];
	assign tile__recv_data__msg[4][19+:19] = tile__send_data__msg[1][57+:19];
	assign tile__send_data__rdy[1][3+:1] = tile__recv_data__rdy[4][1+:1];
	assign tile__recv_data__val[4][1+:1] = tile__send_data__val[1][3+:1];
	assign tile__recv_data__msg[1][57+:19] = tile__send_data__msg[4][19+:19];
	assign tile__send_data__rdy[4][1+:1] = tile__recv_data__rdy[1][3+:1];
	assign tile__recv_data__val[1][3+:1] = tile__send_data__val[4][1+:1];
	assign tile__recv_data__msg[6][0+:19] = tile__send_data__msg[1][38+:19];
	assign tile__send_data__rdy[1][2+:1] = tile__recv_data__rdy[6][0+:1];
	assign tile__recv_data__val[6][0+:1] = tile__send_data__val[1][2+:1];
	assign tile__recv_data__msg[1][38+:19] = tile__send_data__msg[6][0+:19];
	assign tile__send_data__rdy[6][0+:1] = tile__recv_data__rdy[1][2+:1];
	assign tile__recv_data__val[1][2+:1] = tile__send_data__val[6][0+:1];
	assign tile__send_data__rdy[1][0+:1] = 1'd0;
	assign tile__recv_data__val[1][0+:1] = 1'd0;
	assign tile__recv_data__msg[1][0+:19] = 19'h00000;
	assign tile__send_data__rdy[1][1+:1] = 1'd0;
	assign tile__recv_data__val[1][1+:1] = 1'd0;
	assign tile__recv_data__msg[1][19+:19] = 19'h00000;
	assign tile__send_data__rdy[1][6+:1] = 1'd0;
	assign tile__recv_data__val[1][6+:1] = 1'd0;
	assign tile__recv_data__msg[1][114+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[40+:8] = tile__to_mem_raddr__msg[1];
	assign tile__to_mem_raddr__rdy[1] = data_mem__recv_raddr__rdy[5+:1];
	assign data_mem__recv_raddr__val[5+:1] = tile__to_mem_raddr__val[1];
	assign tile__from_mem_rdata__msg[1] = data_mem__send_rdata__msg[95+:19];
	assign data_mem__send_rdata__rdy[5+:1] = tile__from_mem_rdata__rdy[1];
	assign tile__from_mem_rdata__val[1] = data_mem__send_rdata__val[5+:1];
	assign data_mem__recv_waddr__msg[40+:8] = tile__to_mem_waddr__msg[1];
	assign tile__to_mem_waddr__rdy[1] = data_mem__recv_waddr__rdy[5+:1];
	assign data_mem__recv_waddr__val[5+:1] = tile__to_mem_waddr__val[1];
	assign data_mem__recv_wdata__msg[95+:19] = tile__to_mem_wdata__msg[1];
	assign tile__to_mem_wdata__rdy[1] = data_mem__recv_wdata__rdy[5+:1];
	assign data_mem__recv_wdata__val[5+:1] = tile__to_mem_wdata__val[1];
	assign tile__recv_data__msg[6][114+:19] = tile__send_data__msg[2][133+:19];
	assign tile__send_data__rdy[2][7+:1] = tile__recv_data__rdy[6][6+:1];
	assign tile__recv_data__val[6][6+:1] = tile__send_data__val[2][7+:1];
	assign tile__recv_data__msg[1][76+:19] = tile__send_data__msg[2][95+:19];
	assign tile__send_data__rdy[2][5+:1] = tile__recv_data__rdy[1][4+:1];
	assign tile__recv_data__val[1][4+:1] = tile__send_data__val[2][5+:1];
	assign tile__recv_data__msg[3][95+:19] = tile__send_data__msg[2][76+:19];
	assign tile__send_data__rdy[2][4+:1] = tile__recv_data__rdy[3][5+:1];
	assign tile__recv_data__val[3][5+:1] = tile__send_data__val[2][4+:1];
	assign tile__recv_data__msg[5][19+:19] = tile__send_data__msg[2][57+:19];
	assign tile__send_data__rdy[2][3+:1] = tile__recv_data__rdy[5][1+:1];
	assign tile__recv_data__val[5][1+:1] = tile__send_data__val[2][3+:1];
	assign tile__recv_data__msg[2][57+:19] = tile__send_data__msg[5][19+:19];
	assign tile__send_data__rdy[5][1+:1] = tile__recv_data__rdy[2][3+:1];
	assign tile__recv_data__val[2][3+:1] = tile__send_data__val[5][1+:1];
	assign tile__recv_data__msg[7][0+:19] = tile__send_data__msg[2][38+:19];
	assign tile__send_data__rdy[2][2+:1] = tile__recv_data__rdy[7][0+:1];
	assign tile__recv_data__val[7][0+:1] = tile__send_data__val[2][2+:1];
	assign tile__recv_data__msg[2][38+:19] = tile__send_data__msg[7][0+:19];
	assign tile__send_data__rdy[7][0+:1] = tile__recv_data__rdy[2][2+:1];
	assign tile__recv_data__val[2][2+:1] = tile__send_data__val[7][0+:1];
	assign tile__send_data__rdy[2][0+:1] = 1'd0;
	assign tile__recv_data__val[2][0+:1] = 1'd0;
	assign tile__recv_data__msg[2][0+:19] = 19'h00000;
	assign tile__send_data__rdy[2][1+:1] = 1'd0;
	assign tile__recv_data__val[2][1+:1] = 1'd0;
	assign tile__recv_data__msg[2][19+:19] = 19'h00000;
	assign tile__send_data__rdy[2][6+:1] = 1'd0;
	assign tile__recv_data__val[2][6+:1] = 1'd0;
	assign tile__recv_data__msg[2][114+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[32+:8] = tile__to_mem_raddr__msg[2];
	assign tile__to_mem_raddr__rdy[2] = data_mem__recv_raddr__rdy[4+:1];
	assign data_mem__recv_raddr__val[4+:1] = tile__to_mem_raddr__val[2];
	assign tile__from_mem_rdata__msg[2] = data_mem__send_rdata__msg[76+:19];
	assign data_mem__send_rdata__rdy[4+:1] = tile__from_mem_rdata__rdy[2];
	assign tile__from_mem_rdata__val[2] = data_mem__send_rdata__val[4+:1];
	assign data_mem__recv_waddr__msg[32+:8] = tile__to_mem_waddr__msg[2];
	assign tile__to_mem_waddr__rdy[2] = data_mem__recv_waddr__rdy[4+:1];
	assign data_mem__recv_waddr__val[4+:1] = tile__to_mem_waddr__val[2];
	assign data_mem__recv_wdata__msg[76+:19] = tile__to_mem_wdata__msg[2];
	assign tile__to_mem_wdata__rdy[2] = data_mem__recv_wdata__rdy[4+:1];
	assign data_mem__recv_wdata__val[4+:1] = tile__to_mem_wdata__val[2];
	assign tile__recv_data__msg[7][114+:19] = tile__send_data__msg[3][133+:19];
	assign tile__send_data__rdy[3][7+:1] = tile__recv_data__rdy[7][6+:1];
	assign tile__recv_data__val[7][6+:1] = tile__send_data__val[3][7+:1];
	assign tile__recv_data__msg[2][76+:19] = tile__send_data__msg[3][95+:19];
	assign tile__send_data__rdy[3][5+:1] = tile__recv_data__rdy[2][4+:1];
	assign tile__recv_data__val[2][4+:1] = tile__send_data__val[3][5+:1];
	assign tile__recv_data__msg[6][19+:19] = tile__send_data__msg[3][57+:19];
	assign tile__send_data__rdy[3][3+:1] = tile__recv_data__rdy[6][1+:1];
	assign tile__recv_data__val[6][1+:1] = tile__send_data__val[3][3+:1];
	assign tile__recv_data__msg[3][57+:19] = tile__send_data__msg[6][19+:19];
	assign tile__send_data__rdy[6][1+:1] = tile__recv_data__rdy[3][3+:1];
	assign tile__recv_data__val[3][3+:1] = tile__send_data__val[6][1+:1];
	assign tile__send_data__rdy[3][0+:1] = 1'd0;
	assign tile__recv_data__val[3][0+:1] = 1'd0;
	assign tile__recv_data__msg[3][0+:19] = 19'h00000;
	assign tile__send_data__rdy[3][1+:1] = 1'd0;
	assign tile__recv_data__val[3][1+:1] = 1'd0;
	assign tile__recv_data__msg[3][19+:19] = 19'h00000;
	assign tile__send_data__rdy[3][2+:1] = 1'd0;
	assign tile__recv_data__val[3][2+:1] = 1'd0;
	assign tile__recv_data__msg[3][38+:19] = 19'h00000;
	assign tile__send_data__rdy[3][6+:1] = 1'd0;
	assign tile__recv_data__val[3][6+:1] = 1'd0;
	assign tile__recv_data__msg[3][114+:19] = 19'h00000;
	assign tile__send_data__rdy[3][4+:1] = 1'd0;
	assign tile__recv_data__val[3][4+:1] = 1'd0;
	assign tile__recv_data__msg[3][76+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[24+:8] = tile__to_mem_raddr__msg[3];
	assign tile__to_mem_raddr__rdy[3] = data_mem__recv_raddr__rdy[3+:1];
	assign data_mem__recv_raddr__val[3+:1] = tile__to_mem_raddr__val[3];
	assign tile__from_mem_rdata__msg[3] = data_mem__send_rdata__msg[57+:19];
	assign data_mem__send_rdata__rdy[3+:1] = tile__from_mem_rdata__rdy[3];
	assign tile__from_mem_rdata__val[3] = data_mem__send_rdata__val[3+:1];
	assign data_mem__recv_waddr__msg[24+:8] = tile__to_mem_waddr__msg[3];
	assign tile__to_mem_waddr__rdy[3] = data_mem__recv_waddr__rdy[3+:1];
	assign data_mem__recv_waddr__val[3+:1] = tile__to_mem_waddr__val[3];
	assign data_mem__recv_wdata__msg[57+:19] = tile__to_mem_wdata__msg[3];
	assign tile__to_mem_wdata__rdy[3] = data_mem__recv_wdata__rdy[3+:1];
	assign data_mem__recv_wdata__val[3+:1] = tile__to_mem_wdata__val[3];
	assign tile__recv_data__msg[0][133+:19] = tile__send_data__msg[4][114+:19];
	assign tile__send_data__rdy[4][6+:1] = tile__recv_data__rdy[0][7+:1];
	assign tile__recv_data__val[0][7+:1] = tile__send_data__val[4][6+:1];
	assign tile__recv_data__msg[8][114+:19] = tile__send_data__msg[4][133+:19];
	assign tile__send_data__rdy[4][7+:1] = tile__recv_data__rdy[8][6+:1];
	assign tile__recv_data__val[8][6+:1] = tile__send_data__val[4][7+:1];
	assign tile__recv_data__msg[5][95+:19] = tile__send_data__msg[4][76+:19];
	assign tile__send_data__rdy[4][4+:1] = tile__recv_data__rdy[5][5+:1];
	assign tile__recv_data__val[5][5+:1] = tile__send_data__val[4][4+:1];
	assign tile__recv_data__msg[9][0+:19] = tile__send_data__msg[4][38+:19];
	assign tile__send_data__rdy[4][2+:1] = tile__recv_data__rdy[9][0+:1];
	assign tile__recv_data__val[9][0+:1] = tile__send_data__val[4][2+:1];
	assign tile__recv_data__msg[4][38+:19] = tile__send_data__msg[9][0+:19];
	assign tile__send_data__rdy[9][0+:1] = tile__recv_data__rdy[4][2+:1];
	assign tile__recv_data__val[4][2+:1] = tile__send_data__val[9][0+:1];
	assign tile__send_data__rdy[4][0+:1] = 1'd0;
	assign tile__recv_data__val[4][0+:1] = 1'd0;
	assign tile__recv_data__msg[4][0+:19] = 19'h00000;
	assign tile__send_data__rdy[4][3+:1] = 1'd0;
	assign tile__recv_data__val[4][3+:1] = 1'd0;
	assign tile__recv_data__msg[4][57+:19] = 19'h00000;
	assign tile__send_data__rdy[4][5+:1] = 1'd0;
	assign tile__recv_data__val[4][5+:1] = 1'd0;
	assign tile__recv_data__msg[4][95+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[16+:8] = tile__to_mem_raddr__msg[4];
	assign tile__to_mem_raddr__rdy[4] = data_mem__recv_raddr__rdy[2+:1];
	assign data_mem__recv_raddr__val[2+:1] = tile__to_mem_raddr__val[4];
	assign tile__from_mem_rdata__msg[4] = data_mem__send_rdata__msg[38+:19];
	assign data_mem__send_rdata__rdy[2+:1] = tile__from_mem_rdata__rdy[4];
	assign tile__from_mem_rdata__val[4] = data_mem__send_rdata__val[2+:1];
	assign data_mem__recv_waddr__msg[16+:8] = tile__to_mem_waddr__msg[4];
	assign tile__to_mem_waddr__rdy[4] = data_mem__recv_waddr__rdy[2+:1];
	assign data_mem__recv_waddr__val[2+:1] = tile__to_mem_waddr__val[4];
	assign data_mem__recv_wdata__msg[38+:19] = tile__to_mem_wdata__msg[4];
	assign tile__to_mem_wdata__rdy[4] = data_mem__recv_wdata__rdy[2+:1];
	assign data_mem__recv_wdata__val[2+:1] = tile__to_mem_wdata__val[4];
	assign tile__recv_data__msg[1][133+:19] = tile__send_data__msg[5][114+:19];
	assign tile__send_data__rdy[5][6+:1] = tile__recv_data__rdy[1][7+:1];
	assign tile__recv_data__val[1][7+:1] = tile__send_data__val[5][6+:1];
	assign tile__recv_data__msg[9][114+:19] = tile__send_data__msg[5][133+:19];
	assign tile__send_data__rdy[5][7+:1] = tile__recv_data__rdy[9][6+:1];
	assign tile__recv_data__val[9][6+:1] = tile__send_data__val[5][7+:1];
	assign tile__recv_data__msg[4][76+:19] = tile__send_data__msg[5][95+:19];
	assign tile__send_data__rdy[5][5+:1] = tile__recv_data__rdy[4][4+:1];
	assign tile__recv_data__val[4][4+:1] = tile__send_data__val[5][5+:1];
	assign tile__recv_data__msg[6][95+:19] = tile__send_data__msg[5][76+:19];
	assign tile__send_data__rdy[5][4+:1] = tile__recv_data__rdy[6][5+:1];
	assign tile__recv_data__val[6][5+:1] = tile__send_data__val[5][4+:1];
	assign tile__recv_data__msg[8][19+:19] = tile__send_data__msg[5][57+:19];
	assign tile__send_data__rdy[5][3+:1] = tile__recv_data__rdy[8][1+:1];
	assign tile__recv_data__val[8][1+:1] = tile__send_data__val[5][3+:1];
	assign tile__recv_data__msg[5][57+:19] = tile__send_data__msg[8][19+:19];
	assign tile__send_data__rdy[8][1+:1] = tile__recv_data__rdy[5][3+:1];
	assign tile__recv_data__val[5][3+:1] = tile__send_data__val[8][1+:1];
	assign tile__recv_data__msg[10][0+:19] = tile__send_data__msg[5][38+:19];
	assign tile__send_data__rdy[5][2+:1] = tile__recv_data__rdy[10][0+:1];
	assign tile__recv_data__val[10][0+:1] = tile__send_data__val[5][2+:1];
	assign tile__recv_data__msg[5][38+:19] = tile__send_data__msg[10][0+:19];
	assign tile__send_data__rdy[10][0+:1] = tile__recv_data__rdy[5][2+:1];
	assign tile__recv_data__val[5][2+:1] = tile__send_data__val[10][0+:1];
	assign tile__to_mem_raddr__rdy[5] = 1'd0;
	assign tile__from_mem_rdata__val[5] = 1'd0;
	assign tile__from_mem_rdata__msg[5] = 19'h00000;
	assign tile__to_mem_waddr__rdy[5] = 1'd0;
	assign tile__to_mem_wdata__rdy[5] = 1'd0;
	assign tile__recv_data__msg[2][133+:19] = tile__send_data__msg[6][114+:19];
	assign tile__send_data__rdy[6][6+:1] = tile__recv_data__rdy[2][7+:1];
	assign tile__recv_data__val[2][7+:1] = tile__send_data__val[6][6+:1];
	assign tile__recv_data__msg[10][114+:19] = tile__send_data__msg[6][133+:19];
	assign tile__send_data__rdy[6][7+:1] = tile__recv_data__rdy[10][6+:1];
	assign tile__recv_data__val[10][6+:1] = tile__send_data__val[6][7+:1];
	assign tile__recv_data__msg[5][76+:19] = tile__send_data__msg[6][95+:19];
	assign tile__send_data__rdy[6][5+:1] = tile__recv_data__rdy[5][4+:1];
	assign tile__recv_data__val[5][4+:1] = tile__send_data__val[6][5+:1];
	assign tile__recv_data__msg[7][95+:19] = tile__send_data__msg[6][76+:19];
	assign tile__send_data__rdy[6][4+:1] = tile__recv_data__rdy[7][5+:1];
	assign tile__recv_data__val[7][5+:1] = tile__send_data__val[6][4+:1];
	assign tile__recv_data__msg[9][19+:19] = tile__send_data__msg[6][57+:19];
	assign tile__send_data__rdy[6][3+:1] = tile__recv_data__rdy[9][1+:1];
	assign tile__recv_data__val[9][1+:1] = tile__send_data__val[6][3+:1];
	assign tile__recv_data__msg[6][57+:19] = tile__send_data__msg[9][19+:19];
	assign tile__send_data__rdy[9][1+:1] = tile__recv_data__rdy[6][3+:1];
	assign tile__recv_data__val[6][3+:1] = tile__send_data__val[9][1+:1];
	assign tile__recv_data__msg[11][0+:19] = tile__send_data__msg[6][38+:19];
	assign tile__send_data__rdy[6][2+:1] = tile__recv_data__rdy[11][0+:1];
	assign tile__recv_data__val[11][0+:1] = tile__send_data__val[6][2+:1];
	assign tile__recv_data__msg[6][38+:19] = tile__send_data__msg[11][0+:19];
	assign tile__send_data__rdy[11][0+:1] = tile__recv_data__rdy[6][2+:1];
	assign tile__recv_data__val[6][2+:1] = tile__send_data__val[11][0+:1];
	assign tile__to_mem_raddr__rdy[6] = 1'd0;
	assign tile__from_mem_rdata__val[6] = 1'd0;
	assign tile__from_mem_rdata__msg[6] = 19'h00000;
	assign tile__to_mem_waddr__rdy[6] = 1'd0;
	assign tile__to_mem_wdata__rdy[6] = 1'd0;
	assign tile__recv_data__msg[3][133+:19] = tile__send_data__msg[7][114+:19];
	assign tile__send_data__rdy[7][6+:1] = tile__recv_data__rdy[3][7+:1];
	assign tile__recv_data__val[3][7+:1] = tile__send_data__val[7][6+:1];
	assign tile__recv_data__msg[11][114+:19] = tile__send_data__msg[7][133+:19];
	assign tile__send_data__rdy[7][7+:1] = tile__recv_data__rdy[11][6+:1];
	assign tile__recv_data__val[11][6+:1] = tile__send_data__val[7][7+:1];
	assign tile__recv_data__msg[6][76+:19] = tile__send_data__msg[7][95+:19];
	assign tile__send_data__rdy[7][5+:1] = tile__recv_data__rdy[6][4+:1];
	assign tile__recv_data__val[6][4+:1] = tile__send_data__val[7][5+:1];
	assign tile__recv_data__msg[10][19+:19] = tile__send_data__msg[7][57+:19];
	assign tile__send_data__rdy[7][3+:1] = tile__recv_data__rdy[10][1+:1];
	assign tile__recv_data__val[10][1+:1] = tile__send_data__val[7][3+:1];
	assign tile__recv_data__msg[7][57+:19] = tile__send_data__msg[10][19+:19];
	assign tile__send_data__rdy[10][1+:1] = tile__recv_data__rdy[7][3+:1];
	assign tile__recv_data__val[7][3+:1] = tile__send_data__val[10][1+:1];
	assign tile__send_data__rdy[7][1+:1] = 1'd0;
	assign tile__recv_data__val[7][1+:1] = 1'd0;
	assign tile__recv_data__msg[7][19+:19] = 19'h00000;
	assign tile__send_data__rdy[7][2+:1] = 1'd0;
	assign tile__recv_data__val[7][2+:1] = 1'd0;
	assign tile__recv_data__msg[7][38+:19] = 19'h00000;
	assign tile__send_data__rdy[7][4+:1] = 1'd0;
	assign tile__recv_data__val[7][4+:1] = 1'd0;
	assign tile__recv_data__msg[7][76+:19] = 19'h00000;
	assign tile__to_mem_raddr__rdy[7] = 1'd0;
	assign tile__from_mem_rdata__val[7] = 1'd0;
	assign tile__from_mem_rdata__msg[7] = 19'h00000;
	assign tile__to_mem_waddr__rdy[7] = 1'd0;
	assign tile__to_mem_wdata__rdy[7] = 1'd0;
	assign tile__recv_data__msg[4][133+:19] = tile__send_data__msg[8][114+:19];
	assign tile__send_data__rdy[8][6+:1] = tile__recv_data__rdy[4][7+:1];
	assign tile__recv_data__val[4][7+:1] = tile__send_data__val[8][6+:1];
	assign tile__recv_data__msg[12][114+:19] = tile__send_data__msg[8][133+:19];
	assign tile__send_data__rdy[8][7+:1] = tile__recv_data__rdy[12][6+:1];
	assign tile__recv_data__val[12][6+:1] = tile__send_data__val[8][7+:1];
	assign tile__recv_data__msg[9][95+:19] = tile__send_data__msg[8][76+:19];
	assign tile__send_data__rdy[8][4+:1] = tile__recv_data__rdy[9][5+:1];
	assign tile__recv_data__val[9][5+:1] = tile__send_data__val[8][4+:1];
	assign tile__recv_data__msg[13][0+:19] = tile__send_data__msg[8][38+:19];
	assign tile__send_data__rdy[8][2+:1] = tile__recv_data__rdy[13][0+:1];
	assign tile__recv_data__val[13][0+:1] = tile__send_data__val[8][2+:1];
	assign tile__recv_data__msg[8][38+:19] = tile__send_data__msg[13][0+:19];
	assign tile__send_data__rdy[13][0+:1] = tile__recv_data__rdy[8][2+:1];
	assign tile__recv_data__val[8][2+:1] = tile__send_data__val[13][0+:1];
	assign tile__send_data__rdy[8][0+:1] = 1'd0;
	assign tile__recv_data__val[8][0+:1] = 1'd0;
	assign tile__recv_data__msg[8][0+:19] = 19'h00000;
	assign tile__send_data__rdy[8][3+:1] = 1'd0;
	assign tile__recv_data__val[8][3+:1] = 1'd0;
	assign tile__recv_data__msg[8][57+:19] = 19'h00000;
	assign tile__send_data__rdy[8][5+:1] = 1'd0;
	assign tile__recv_data__val[8][5+:1] = 1'd0;
	assign tile__recv_data__msg[8][95+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[8+:8] = tile__to_mem_raddr__msg[8];
	assign tile__to_mem_raddr__rdy[8] = data_mem__recv_raddr__rdy[1+:1];
	assign data_mem__recv_raddr__val[1+:1] = tile__to_mem_raddr__val[8];
	assign tile__from_mem_rdata__msg[8] = data_mem__send_rdata__msg[19+:19];
	assign data_mem__send_rdata__rdy[1+:1] = tile__from_mem_rdata__rdy[8];
	assign tile__from_mem_rdata__val[8] = data_mem__send_rdata__val[1+:1];
	assign data_mem__recv_waddr__msg[8+:8] = tile__to_mem_waddr__msg[8];
	assign tile__to_mem_waddr__rdy[8] = data_mem__recv_waddr__rdy[1+:1];
	assign data_mem__recv_waddr__val[1+:1] = tile__to_mem_waddr__val[8];
	assign data_mem__recv_wdata__msg[19+:19] = tile__to_mem_wdata__msg[8];
	assign tile__to_mem_wdata__rdy[8] = data_mem__recv_wdata__rdy[1+:1];
	assign data_mem__recv_wdata__val[1+:1] = tile__to_mem_wdata__val[8];
	assign tile__recv_data__msg[5][133+:19] = tile__send_data__msg[9][114+:19];
	assign tile__send_data__rdy[9][6+:1] = tile__recv_data__rdy[5][7+:1];
	assign tile__recv_data__val[5][7+:1] = tile__send_data__val[9][6+:1];
	assign tile__recv_data__msg[13][114+:19] = tile__send_data__msg[9][133+:19];
	assign tile__send_data__rdy[9][7+:1] = tile__recv_data__rdy[13][6+:1];
	assign tile__recv_data__val[13][6+:1] = tile__send_data__val[9][7+:1];
	assign tile__recv_data__msg[8][76+:19] = tile__send_data__msg[9][95+:19];
	assign tile__send_data__rdy[9][5+:1] = tile__recv_data__rdy[8][4+:1];
	assign tile__recv_data__val[8][4+:1] = tile__send_data__val[9][5+:1];
	assign tile__recv_data__msg[10][95+:19] = tile__send_data__msg[9][76+:19];
	assign tile__send_data__rdy[9][4+:1] = tile__recv_data__rdy[10][5+:1];
	assign tile__recv_data__val[10][5+:1] = tile__send_data__val[9][4+:1];
	assign tile__recv_data__msg[12][19+:19] = tile__send_data__msg[9][57+:19];
	assign tile__send_data__rdy[9][3+:1] = tile__recv_data__rdy[12][1+:1];
	assign tile__recv_data__val[12][1+:1] = tile__send_data__val[9][3+:1];
	assign tile__recv_data__msg[9][57+:19] = tile__send_data__msg[12][19+:19];
	assign tile__send_data__rdy[12][1+:1] = tile__recv_data__rdy[9][3+:1];
	assign tile__recv_data__val[9][3+:1] = tile__send_data__val[12][1+:1];
	assign tile__recv_data__msg[14][0+:19] = tile__send_data__msg[9][38+:19];
	assign tile__send_data__rdy[9][2+:1] = tile__recv_data__rdy[14][0+:1];
	assign tile__recv_data__val[14][0+:1] = tile__send_data__val[9][2+:1];
	assign tile__recv_data__msg[9][38+:19] = tile__send_data__msg[14][0+:19];
	assign tile__send_data__rdy[14][0+:1] = tile__recv_data__rdy[9][2+:1];
	assign tile__recv_data__val[9][2+:1] = tile__send_data__val[14][0+:1];
	assign tile__to_mem_raddr__rdy[9] = 1'd0;
	assign tile__from_mem_rdata__val[9] = 1'd0;
	assign tile__from_mem_rdata__msg[9] = 19'h00000;
	assign tile__to_mem_waddr__rdy[9] = 1'd0;
	assign tile__to_mem_wdata__rdy[9] = 1'd0;
	assign tile__recv_data__msg[6][133+:19] = tile__send_data__msg[10][114+:19];
	assign tile__send_data__rdy[10][6+:1] = tile__recv_data__rdy[6][7+:1];
	assign tile__recv_data__val[6][7+:1] = tile__send_data__val[10][6+:1];
	assign tile__recv_data__msg[14][114+:19] = tile__send_data__msg[10][133+:19];
	assign tile__send_data__rdy[10][7+:1] = tile__recv_data__rdy[14][6+:1];
	assign tile__recv_data__val[14][6+:1] = tile__send_data__val[10][7+:1];
	assign tile__recv_data__msg[9][76+:19] = tile__send_data__msg[10][95+:19];
	assign tile__send_data__rdy[10][5+:1] = tile__recv_data__rdy[9][4+:1];
	assign tile__recv_data__val[9][4+:1] = tile__send_data__val[10][5+:1];
	assign tile__recv_data__msg[11][95+:19] = tile__send_data__msg[10][76+:19];
	assign tile__send_data__rdy[10][4+:1] = tile__recv_data__rdy[11][5+:1];
	assign tile__recv_data__val[11][5+:1] = tile__send_data__val[10][4+:1];
	assign tile__recv_data__msg[13][19+:19] = tile__send_data__msg[10][57+:19];
	assign tile__send_data__rdy[10][3+:1] = tile__recv_data__rdy[13][1+:1];
	assign tile__recv_data__val[13][1+:1] = tile__send_data__val[10][3+:1];
	assign tile__recv_data__msg[10][57+:19] = tile__send_data__msg[13][19+:19];
	assign tile__send_data__rdy[13][1+:1] = tile__recv_data__rdy[10][3+:1];
	assign tile__recv_data__val[10][3+:1] = tile__send_data__val[13][1+:1];
	assign tile__recv_data__msg[15][0+:19] = tile__send_data__msg[10][38+:19];
	assign tile__send_data__rdy[10][2+:1] = tile__recv_data__rdy[15][0+:1];
	assign tile__recv_data__val[15][0+:1] = tile__send_data__val[10][2+:1];
	assign tile__recv_data__msg[10][38+:19] = tile__send_data__msg[15][0+:19];
	assign tile__send_data__rdy[15][0+:1] = tile__recv_data__rdy[10][2+:1];
	assign tile__recv_data__val[10][2+:1] = tile__send_data__val[15][0+:1];
	assign tile__to_mem_raddr__rdy[10] = 1'd0;
	assign tile__from_mem_rdata__val[10] = 1'd0;
	assign tile__from_mem_rdata__msg[10] = 19'h00000;
	assign tile__to_mem_waddr__rdy[10] = 1'd0;
	assign tile__to_mem_wdata__rdy[10] = 1'd0;
	assign tile__recv_data__msg[7][133+:19] = tile__send_data__msg[11][114+:19];
	assign tile__send_data__rdy[11][6+:1] = tile__recv_data__rdy[7][7+:1];
	assign tile__recv_data__val[7][7+:1] = tile__send_data__val[11][6+:1];
	assign tile__recv_data__msg[15][114+:19] = tile__send_data__msg[11][133+:19];
	assign tile__send_data__rdy[11][7+:1] = tile__recv_data__rdy[15][6+:1];
	assign tile__recv_data__val[15][6+:1] = tile__send_data__val[11][7+:1];
	assign tile__recv_data__msg[10][76+:19] = tile__send_data__msg[11][95+:19];
	assign tile__send_data__rdy[11][5+:1] = tile__recv_data__rdy[10][4+:1];
	assign tile__recv_data__val[10][4+:1] = tile__send_data__val[11][5+:1];
	assign tile__recv_data__msg[14][19+:19] = tile__send_data__msg[11][57+:19];
	assign tile__send_data__rdy[11][3+:1] = tile__recv_data__rdy[14][1+:1];
	assign tile__recv_data__val[14][1+:1] = tile__send_data__val[11][3+:1];
	assign tile__recv_data__msg[11][57+:19] = tile__send_data__msg[14][19+:19];
	assign tile__send_data__rdy[14][1+:1] = tile__recv_data__rdy[11][3+:1];
	assign tile__recv_data__val[11][3+:1] = tile__send_data__val[14][1+:1];
	assign tile__send_data__rdy[11][1+:1] = 1'd0;
	assign tile__recv_data__val[11][1+:1] = 1'd0;
	assign tile__recv_data__msg[11][19+:19] = 19'h00000;
	assign tile__send_data__rdy[11][2+:1] = 1'd0;
	assign tile__recv_data__val[11][2+:1] = 1'd0;
	assign tile__recv_data__msg[11][38+:19] = 19'h00000;
	assign tile__send_data__rdy[11][4+:1] = 1'd0;
	assign tile__recv_data__val[11][4+:1] = 1'd0;
	assign tile__recv_data__msg[11][76+:19] = 19'h00000;
	assign tile__to_mem_raddr__rdy[11] = 1'd0;
	assign tile__from_mem_rdata__val[11] = 1'd0;
	assign tile__from_mem_rdata__msg[11] = 19'h00000;
	assign tile__to_mem_waddr__rdy[11] = 1'd0;
	assign tile__to_mem_wdata__rdy[11] = 1'd0;
	assign tile__recv_data__msg[8][133+:19] = tile__send_data__msg[12][114+:19];
	assign tile__send_data__rdy[12][6+:1] = tile__recv_data__rdy[8][7+:1];
	assign tile__recv_data__val[8][7+:1] = tile__send_data__val[12][6+:1];
	assign tile__recv_data__msg[13][95+:19] = tile__send_data__msg[12][76+:19];
	assign tile__send_data__rdy[12][4+:1] = tile__recv_data__rdy[13][5+:1];
	assign tile__recv_data__val[13][5+:1] = tile__send_data__val[12][4+:1];
	assign tile__send_data__rdy[12][3+:1] = 1'd0;
	assign tile__recv_data__val[12][3+:1] = 1'd0;
	assign tile__recv_data__msg[12][57+:19] = 19'h00000;
	assign tile__send_data__rdy[12][2+:1] = 1'd0;
	assign tile__recv_data__val[12][2+:1] = 1'd0;
	assign tile__recv_data__msg[12][38+:19] = 19'h00000;
	assign tile__send_data__rdy[12][0+:1] = 1'd0;
	assign tile__recv_data__val[12][0+:1] = 1'd0;
	assign tile__recv_data__msg[12][0+:19] = 19'h00000;
	assign tile__send_data__rdy[12][7+:1] = 1'd0;
	assign tile__recv_data__val[12][7+:1] = 1'd0;
	assign tile__recv_data__msg[12][133+:19] = 19'h00000;
	assign tile__send_data__rdy[12][5+:1] = 1'd0;
	assign tile__recv_data__val[12][5+:1] = 1'd0;
	assign tile__recv_data__msg[12][95+:19] = 19'h00000;
	assign data_mem__recv_raddr__msg[0+:8] = tile__to_mem_raddr__msg[12];
	assign tile__to_mem_raddr__rdy[12] = data_mem__recv_raddr__rdy[0+:1];
	assign data_mem__recv_raddr__val[0+:1] = tile__to_mem_raddr__val[12];
	assign tile__from_mem_rdata__msg[12] = data_mem__send_rdata__msg[0+:19];
	assign data_mem__send_rdata__rdy[0+:1] = tile__from_mem_rdata__rdy[12];
	assign tile__from_mem_rdata__val[12] = data_mem__send_rdata__val[0+:1];
	assign data_mem__recv_waddr__msg[0+:8] = tile__to_mem_waddr__msg[12];
	assign tile__to_mem_waddr__rdy[12] = data_mem__recv_waddr__rdy[0+:1];
	assign data_mem__recv_waddr__val[0+:1] = tile__to_mem_waddr__val[12];
	assign data_mem__recv_wdata__msg[0+:19] = tile__to_mem_wdata__msg[12];
	assign tile__to_mem_wdata__rdy[12] = data_mem__recv_wdata__rdy[0+:1];
	assign data_mem__recv_wdata__val[0+:1] = tile__to_mem_wdata__val[12];
	assign tile__recv_data__msg[9][133+:19] = tile__send_data__msg[13][114+:19];
	assign tile__send_data__rdy[13][6+:1] = tile__recv_data__rdy[9][7+:1];
	assign tile__recv_data__val[9][7+:1] = tile__send_data__val[13][6+:1];
	assign tile__recv_data__msg[12][76+:19] = tile__send_data__msg[13][95+:19];
	assign tile__send_data__rdy[13][5+:1] = tile__recv_data__rdy[12][4+:1];
	assign tile__recv_data__val[12][4+:1] = tile__send_data__val[13][5+:1];
	assign tile__recv_data__msg[14][95+:19] = tile__send_data__msg[13][76+:19];
	assign tile__send_data__rdy[13][4+:1] = tile__recv_data__rdy[14][5+:1];
	assign tile__recv_data__val[14][5+:1] = tile__send_data__val[13][4+:1];
	assign tile__send_data__rdy[13][3+:1] = 1'd0;
	assign tile__recv_data__val[13][3+:1] = 1'd0;
	assign tile__recv_data__msg[13][57+:19] = 19'h00000;
	assign tile__send_data__rdy[13][2+:1] = 1'd0;
	assign tile__recv_data__val[13][2+:1] = 1'd0;
	assign tile__recv_data__msg[13][38+:19] = 19'h00000;
	assign tile__send_data__rdy[13][7+:1] = 1'd0;
	assign tile__recv_data__val[13][7+:1] = 1'd0;
	assign tile__recv_data__msg[13][133+:19] = 19'h00000;
	assign tile__to_mem_raddr__rdy[13] = 1'd0;
	assign tile__from_mem_rdata__val[13] = 1'd0;
	assign tile__from_mem_rdata__msg[13] = 19'h00000;
	assign tile__to_mem_waddr__rdy[13] = 1'd0;
	assign tile__to_mem_wdata__rdy[13] = 1'd0;
	assign tile__recv_data__msg[10][133+:19] = tile__send_data__msg[14][114+:19];
	assign tile__send_data__rdy[14][6+:1] = tile__recv_data__rdy[10][7+:1];
	assign tile__recv_data__val[10][7+:1] = tile__send_data__val[14][6+:1];
	assign tile__recv_data__msg[13][76+:19] = tile__send_data__msg[14][95+:19];
	assign tile__send_data__rdy[14][5+:1] = tile__recv_data__rdy[13][4+:1];
	assign tile__recv_data__val[13][4+:1] = tile__send_data__val[14][5+:1];
	assign tile__recv_data__msg[15][95+:19] = tile__send_data__msg[14][76+:19];
	assign tile__send_data__rdy[14][4+:1] = tile__recv_data__rdy[15][5+:1];
	assign tile__recv_data__val[15][5+:1] = tile__send_data__val[14][4+:1];
	assign tile__send_data__rdy[14][3+:1] = 1'd0;
	assign tile__recv_data__val[14][3+:1] = 1'd0;
	assign tile__recv_data__msg[14][57+:19] = 19'h00000;
	assign tile__send_data__rdy[14][2+:1] = 1'd0;
	assign tile__recv_data__val[14][2+:1] = 1'd0;
	assign tile__recv_data__msg[14][38+:19] = 19'h00000;
	assign tile__send_data__rdy[14][7+:1] = 1'd0;
	assign tile__recv_data__val[14][7+:1] = 1'd0;
	assign tile__recv_data__msg[14][133+:19] = 19'h00000;
	assign tile__to_mem_raddr__rdy[14] = 1'd0;
	assign tile__from_mem_rdata__val[14] = 1'd0;
	assign tile__from_mem_rdata__msg[14] = 19'h00000;
	assign tile__to_mem_waddr__rdy[14] = 1'd0;
	assign tile__to_mem_wdata__rdy[14] = 1'd0;
	assign tile__recv_data__msg[11][133+:19] = tile__send_data__msg[15][114+:19];
	assign tile__send_data__rdy[15][6+:1] = tile__recv_data__rdy[11][7+:1];
	assign tile__recv_data__val[11][7+:1] = tile__send_data__val[15][6+:1];
	assign tile__recv_data__msg[14][76+:19] = tile__send_data__msg[15][95+:19];
	assign tile__send_data__rdy[15][5+:1] = tile__recv_data__rdy[14][4+:1];
	assign tile__recv_data__val[14][4+:1] = tile__send_data__val[15][5+:1];
	assign tile__send_data__rdy[15][3+:1] = 1'd0;
	assign tile__recv_data__val[15][3+:1] = 1'd0;
	assign tile__recv_data__msg[15][57+:19] = 19'h00000;
	assign tile__send_data__rdy[15][2+:1] = 1'd0;
	assign tile__recv_data__val[15][2+:1] = 1'd0;
	assign tile__recv_data__msg[15][38+:19] = 19'h00000;
	assign tile__send_data__rdy[15][1+:1] = 1'd0;
	assign tile__recv_data__val[15][1+:1] = 1'd0;
	assign tile__recv_data__msg[15][19+:19] = 19'h00000;
	assign tile__send_data__rdy[15][7+:1] = 1'd0;
	assign tile__recv_data__val[15][7+:1] = 1'd0;
	assign tile__recv_data__msg[15][133+:19] = 19'h00000;
	assign tile__send_data__rdy[15][4+:1] = 1'd0;
	assign tile__recv_data__val[15][4+:1] = 1'd0;
	assign tile__recv_data__msg[15][76+:19] = 19'h00000;
	assign tile__to_mem_raddr__rdy[15] = 1'd0;
	assign tile__from_mem_rdata__val[15] = 1'd0;
	assign tile__from_mem_rdata__msg[15] = 19'h00000;
	assign tile__to_mem_waddr__rdy[15] = 1'd0;
	assign tile__to_mem_wdata__rdy[15] = 1'd0;
endmodule
