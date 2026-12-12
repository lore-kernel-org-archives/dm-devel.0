Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069480;
	b=1f98WiBIqxuI5CHsqFS/BvckNf2UF+ZcoLJsrxluSzf2fIB072CvqZKOpsZ5IrrHyo/l
	 CdRS/9W8fYbARaIuEx6fwANAmbS9XpsnCLjUtRzA5VSyqg9WJkXIo6r+s7A8iw6vLtq1n
	 JsY3NpKgIC/aje4De+HBHmMQI7peGk15/F8NCYvyN0VYx5FYTzh658SFV0fknWicq25A2
	 66r1oNf1YEZl2zVGLlNXJGbg5Yet92ab6RL6t/DaP3hvg7DVyvgKJhmFh9TkvnHNc77FL
	 ZqUiNtjgcF8Ng3yM21DIFmcLIg5M3uZKTEc4B/cHkx0GaAOmPzsMFw72OHNQcCIOmxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2yxOw2ytrwGOOpLQ8lFvN7lILj0/Vaki0s0HDw5kHTo=;
	b=TDEotvFjbUbvfaftk30u/8SG5FKXvS0PYzNEMBfZvco70nUdmbFu/c4SlWN7QZXia5tu
	 qkZUO5SgtMkomjjz46CDrzaS8ucTjG/WGrPB6PiiayUNOhfdRzzmhhFd8zmypr1Gmyq32
	 /x3Ol+AIisaigmrRp/X4hfhz86a7D1B3h7kLp0UUB0DrjykASLy5C7GfvwCFS2b+ejGNA
	 DH6NQkfM4bJyI2WSQjSjBBiUn7mizT4IIjH885Bm5fzgRcs5velZa6kJUAlr7haIfnvIX
	 OORYya4IkZCFomSgWMCydPzb7d+wSpbfML5vcDrUnKPQQbXCRnfB6yUCcY5R8NyDY1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7yD1L03;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AF5606A31A;
	Sat, 12 Dec 2026 09:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7yD1L03
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797069480;
	b=iOKSHzxSwLv8HVAbVDSmeaWw3sX0EErdkp1HsGVJ1SkuZUgBoWFiUd4uDdLLt1rCXppl
	 pWtPxHP9D84cvs091SVcts5gv5BCb0mDFKOrV8kj79EEAMZeR1lsDOFRnraOLKNtjdfxk
	 I846thwhRzMdAno5a20WufzeJQ0q1ehBNfXFH50XF6x2SLqjiLJYN3TVkMMeCMKhuFPsz
	 Cv1+12NWhNA4+erYH/8dr7rtDzYCazF2KCb5j9l1gfh//iSlxx3L7IiRy4M2Eo8r2J150
	 37AjoLPq1qFHy62tN4dLEnT4hVbXnHkEj55u1XmV1GmtpKg1xDnvF/tcRV3DN6tmJ9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797069480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2yxOw2ytrwGOOpLQ8lFvN7lILj0/Vaki0s0HDw5kHTo=;
	b=DlW1Oytr+pcUumHTTZV9IwhlraM9cSS84ymvaso80LpKdbft6Z7Fseza992H4qaUKeDN
	 KQ+AYt4C9vbdliGOnFxVLPXWcmyFyAgIBFnePLhG4Vj4kEetsI9ng9y26PNudkiWYDb77
	 9MSjlPZsOeF7JO7ZojhlSFPWYO3DozbZIq/8hk74RN5PInk7W0MDUcp9GcKr33mSrFU1a
	 4Wj5cXlQ7ErA2HHx154oXfPxDSCYuPG9/1NpolHWHRVw0dIIpfOi6rz2uGwhr3XMRmk56
	 Q8TgMlerszGxYMfVVIgnYYo9uM8jchYamMJfOEu88gWVZzU60RGoLkozeIB1LMGG56Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C69D1F00936;
	Sat, 12 Dec 2026 09:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069480;
	bh=2yxOw2ytrwGOOpLQ8lFvN7lILj0/Vaki0s0HDw5kHTo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B7yD1L0303TMtEOHzKGzh7zACCw09ihPzitiyxnPNAiD2H3687e879KsrWYYK4dRX
	 29+gyGZvMuN9Q3y6P2g/BmGfycgGZOVNuyIhop5EHFRj00KVXRsIu+2PCioPOfoRdw
	 cZsvkEJMHvz8JIR0qLFsWilO7gCU1qihvj5LCiaxH9g6bxufCAGufFUOCMvNUExas7
	 xeADhUn9mjKAJPG8y4URPC3P8Pbo96GNohYx1ywQ6ctlabVMnIfA4bSlD0YEMlB9Rc
	 qextqofem3Yg/FWpwLQRIHfeOsBpCfhtiTTq229qfono/peGnej6A3N4VhEzqrnTaj
	 /NW+96uhJ2Obw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4C5052DCA;
	Sat, 12 Dec 2026 09:57:58 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 16:57:58 +0700
Subject: [PATCH] dm cache: fix discard limits on large origins
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKUaHWsC/yXMQQ5AMBBA0avIrDVpR9PgKmKhDAZBWkQi7q5Yv
 sX/F3hyTB7y6AJHB3te5gAVR1D31dyR4CYYUKJRqFCMdu/EhAlqYTBrMqlTMlpCCFZHLZ/frCh
 /+90OVG/vAe77AQGa5cVuAAAA
X-Change-ID: 20261212-kbug-l2324-629d9048e640
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797069478; l=3806;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=qTYzE5PtiPJhSIA+juGYv1b9wUZg4i/WKi6d4WPYfXA=;
 b=x9XU4HQvE0SAYIPBkiBNGp/yHdEDtxumbhuvqWZSKfMCiXZOwiG0keHQqLaLAn9xbXLl2Hcdl
 ISA/Rtv2IkjBA1167WVICxJQleF49nbKRGzliTe30l+I+X7EZmoVMQB
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

When discards are not passed down, set_discard_limits() multiplies the
32-bit discard_block_size by 1024 before widening it, which overflows
on large origins. With 256KiB cache blocks and a 32TiB origin
max_hw_discard_sectors becomes 0 and blkdiscard fails with EOPNOTSUPP.
On bigger origins the discard block reaches 4GiB, which fits neither
discard_granularity nor a bio, so discard cannot work there.

Multiply in 64 bits and cap the result at UINT_MAX. Keep the discard
block below 4GiB. Large origins then have more than 2^14 discard blocks.
Refuse a table that needs more than INT_MAX of them, in place of the
discard block size check that can no longer trigger.

Tested in a KVM guest with no_discard_passdown, 256KiB cache blocks and
dm-zero origins from 1TiB to 16PiB. Above 16TiB discard_max_bytes was 0
and is now 2199023255040, and a whole-device blkdiscard marks every
discard block. A discard bitset saved with the old block size loads
correctly.

Found by a static analysis tool.

Fixes: 08b184514f65 ("dm cache: revert "prevent corruption caused by discard_block_size > cache_block_size"")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/md/dm-cache-target.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/md/dm-cache-target.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/md/dm-cache-target.c b/drivers/md/dm-cache-target.c
index 969d60cf653e..0cd572ae4ddc 100644
--- a/drivers/md/dm-cache-target.c
+++ b/drivers/md/dm-cache-target.c
@@ -2377,7 +2377,8 @@ static int create_cache_policy(struct cache *cache, struct cache_args *ca,
 
 /*
  * We want the discard block size to be at least the size of the cache
- * block size and have no more than 2^14 discard blocks across the origin.
+ * block size and have no more than 2^14 discard blocks across the origin,
+ * unless that needs a discard block too big for the discard granularity.
  */
 #define MAX_DISCARD_BLOCKS (1 << 14)
 
@@ -2393,7 +2394,8 @@ static sector_t calculate_discard_block_size(sector_t cache_block_size,
 	sector_t discard_block_size = cache_block_size;
 
 	if (origin_size)
-		while (too_many_discard_blocks(discard_block_size, origin_size))
+		while (too_many_discard_blocks(discard_block_size, origin_size) &&
+		       discard_block_size * 2 <= UINT_MAX >> SECTOR_SHIFT)
 			discard_block_size *= 2;
 
 	return discard_block_size;
@@ -2524,8 +2526,8 @@ static int cache_create(struct cache_args *ca, struct cache **result)
 	discard_block_size =
 		calculate_discard_block_size(cache->sectors_per_block,
 					     cache->origin_sectors);
-	if (discard_block_size > U32_MAX) {
-		*error = "Discard block size exceeds 32 bits";
+	if (dm_sector_div_up(cache->origin_sectors, discard_block_size) > INT_MAX) {
+		*error = "Too many discard blocks";
 		r = -EOVERFLOW;
 		goto bad;
 	}
@@ -3524,8 +3526,8 @@ static void set_discard_limits(struct cache *cache, struct queue_limits *limits)
 
 	if (!cache->features.discard_passdown) {
 		/* No passdown is done so setting own virtual limits */
-		limits->max_hw_discard_sectors = min_t(sector_t, cache->discard_block_size * 1024,
-						       cache->origin_sectors);
+		limits->max_hw_discard_sectors = min3((sector_t)cache->discard_block_size * 1024,
+						      cache->origin_sectors, UINT_MAX);
 		limits->discard_granularity = cache->discard_block_size << SECTOR_SHIFT;
 		return;
 	}

---
base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
change-id: 20261212-kbug-l2324-629d9048e640

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


