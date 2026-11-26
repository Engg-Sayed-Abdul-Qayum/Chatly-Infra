# This Script is used Set Ubuntu User Password inside Server only.

#!/bin/bash

echo -e "123\n123" | sudo passwd ubuntu

chmod +x Setup.sh

# --------------------------------------------------------------------------
# 4. Jenkins Installation Done now Docker Installation starting
# --------------------------------------------------------------------------

./Docker.sh