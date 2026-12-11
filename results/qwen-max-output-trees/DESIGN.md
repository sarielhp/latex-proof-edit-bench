# Qwen at Lumen’s maximum output budget

Run one separate conditioned-tree edit at high effort using the same prompt as the original Qwen comparison. The model profile explicitly requests 262,144 output tokens, the maximum advertised by the gateway. Allow 1,800 seconds for the call. Compare the returned proof with the standard profile. Record a runner failure separately if the route cannot return an answer within these conditions. This diagnostic was chosen after the earlier truncations.
