SURENDER MIPS 16-bit - versi perbaikan
Femiel JM T - 14S22002

SUMBER DAN ATRIBUSI
Kode awal menyebut proyek single-cycle MIPS dari fpga4student.com.
Komentar identitas menandai versi ini tanpa menghapus atribusi sumber awal.

YANG DIPERBAIKI
1. Semua source VHDL tetap terdaftar pada proyek utama MIPS_VHDL.qpf.
2. NativeLink diarahkan ke testbench tb_MIPS_VHDL.
3. Testbench kini memeriksa reset, pergerakan PC, alignment PC, loop,
   branch ke x000C, keluaran ALU, dan timeout otomatis.
4. MIPS_VHDL.sdc menetapkan clock 20 MHz (periode 50 ns) agar analisis
   timing mempunyai target yang jelas dan realistis untuk CPU single-cycle.
5. Komentar identitas ditambahkan pada source.

CARA KOMPILASI DI QUARTUS II 13.0 SP1
1. Buka MIPS_VHDL.qpf (jangan jadikan tb_MIPS_VHDL sebagai top-level FPGA).
2. Pastikan device: Cyclone II EP2C20F484C7, atau ubah sesuai board Anda.
3. Pilih Processing > Start Compilation.
4. Pastikan Flow Status = Successful dan tidak ada timing violation.

CARA SIMULASI DI MODELSIM-ALTERA
1. Setelah Analysis & Synthesis berhasil, pilih:
   Tools > Run Simulation Tool > RTL Simulation.
2. Jalankan simulasi sekurangnya 2 us (perintah ModelSim: run 2 us).
3. Jika pengujian benar, simulasi selesai tanpa pesan kegagalan.
4. Pesan berawalan FAIL menunjukkan bagian yang perlu diperiksa.

CATATAN PENTING
- Testbench adalah kode simulasi dan tidak untuk disintesis menjadi FPGA.
- Clock 20 MHz dipilih konservatif. Jangan menaikkan frekuensi sebelum
  laporan TimeQuest menunjukkan setup/hold slack tidak negatif.
- Keberhasilan pada board fisik masih memerlukan assignment pin sesuai board,
  level tegangan I/O, clock board, dan pengujian perangkat nyata.
