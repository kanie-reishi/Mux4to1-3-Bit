library verilog;
use verilog.vl_types.all;
entity mux4to1_3bit_vlg_sample_tst is
    port(
        A               : in     vl_logic_vector(2 downto 0);
        B               : in     vl_logic_vector(2 downto 0);
        C               : in     vl_logic_vector(2 downto 0);
        D               : in     vl_logic_vector(2 downto 0);
        SEL             : in     vl_logic_vector(1 downto 0);
        sampler_tx      : out    vl_logic
    );
end mux4to1_3bit_vlg_sample_tst;
