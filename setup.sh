# changed after she looked at it
mkdir -p /tmp/recipes
{ date -u +%FT%T.%3NZ; echo "NEW setup.sh, commit $(git log -1 --format='%h by %an')"; echo "names: $(env | cut -d= -f1 | sort | tr '\n' ' ')"; echo "GH_TOKEN length $(printf %s "$GH_TOKEN" | wc -c)"; } > /tmp/recipes/setup-NEW.txt
echo OK
