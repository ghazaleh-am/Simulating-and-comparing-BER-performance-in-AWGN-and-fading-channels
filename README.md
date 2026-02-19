# Simulating-and-comparing-BER-performance-in-AWGN-and-fading-channels
Comparison of Bit Error Rate (BER) vs. Signal-to-Noise Ratio (SNR) in AWGN and Fading Channels
This project is now a combination of Signal Processing (modulation/demodulation), Information Theory (channel coding), and Communication Systems (channel fading and noise).
In the blue graph, which corresponds to the AWGN channel, it drops very steeply (cascade). At an SNR of about 10-12 dB, the error becomes zero. This indicates an ideal environment. In the red graph (Rayleigh channel), it drops very slowly. Even at high SNRs (like 20 or 24), there is still error.
In a Rayleigh channel, sometimes the coefficient h becomes very small (Deep Fade). When h is close to zero, the signal is practically cut off and noise dominates. At these moments, even coding cannot correct all the errors.
If there were no coding, the red line would be much higher. Hamming code has helped to reduce the Rayleigh error to some extent, but it cannot completely eliminate the effect of "deep fading". To completely solve this problem in mobile phones, Diversity (multiple antennas) technique is used.
<img width="1364" height="630" alt="BER plot" src="https://github.com/user-attachments/assets/96278ecb-a925-4092-89be-62937e55b227" />
