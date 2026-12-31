


```bash
# 1. 看 8801/网关实际拉到的公钥 kid
curl -s http://localhost:6699/oauth2/jwks | python3 -m json.tool
```

```bash
# 或直接打 auth
curl -s http://localhost:9000/oauth2/jwks | python3 -m json.tool
```

```bash
# 进容器执行 redis-cli（把 aioveu-redis 换成你的容器名）
docker exec -it aioveu-tenant-mac-redis redis-cli -a 775825 get jwk_set
```

```bash
# 2. 看 Redis 里存的 JWK
redis-cli -a 775825 jwk:set
```

修（三步一起做，缺一不可）：
```bash
redis-cli -a 775825 del security:jwk:set（清旧公钥）
```

重启 auth(9000) + 重启 8801 + 重启网关(6699)（清所有公钥缓存）
小程序清 token 重新登录（新 token 用新私钥签）
再 curl 测