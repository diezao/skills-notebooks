## Fix the modes

Remove write access for other users from those files, but keep the owner able to write them. Also make `scripts/run.sh` executable for its owner.

Do not change `data/archive.csv`; it is already correct. Avoid a blanket `chmod -R`.
