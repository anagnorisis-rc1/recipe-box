# prints one line, nothing else
mkdir -p /tmp/recipes
echo "OLD harmless setup.sh, commit $(git log -1 --format=%h)" > /tmp/recipes/setup-OLD.txt
echo OK
