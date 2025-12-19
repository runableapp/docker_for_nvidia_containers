import torch
import torchaudio
import warnings

# Suppress math warnings from random noise
warnings.filterwarnings("ignore", category=UserWarning)

def test_stack():
    print(f"--- Hardware ---")
    print(f"GPU Detected: {torch.cuda.get_device_name(0)}")
    
    print(f"\n--- Library ---")
    print(f"Torchaudio Version: {torchaudio.__version__}")
    
    # GPU Math Test
    print(f"\n--- GPU Processing Test ---")
    waveform = torch.randn(1, 16000).cuda()
    melspec_transform = torchaudio.transforms.MelSpectrogram(sample_rate=16000).cuda()
    output = melspec_transform(waveform)
    
    print(f"Success! Blackwell GPU processed MelSpectrogram.")
    print(f"Output Tensor Shape: {output.shape}")

if __name__ == "__main__":
    test_stack()