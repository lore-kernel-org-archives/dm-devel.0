Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797129236;
	b=TbItI5O0sjj3cy/eleZcAJX2siZtur3A6F7SCPGmUvinXViGhtdRNqPMKBf9G8ruZWcK
	 T+ukLgDbTBgXCWD8bMUnYMZsURsUOsYWNlb4clsaeDffbCodhybgxYCY33Us+prOas+zh
	 eTTsKIZzLE3iEI5BVvqHrigbEThWGX4AAT1+mP9gCpIkfmMkp5gFeYCtmI13VEIBywgD+
	 NHPYGgK/H5+k/WMurl3+YayToAo/5IWV3OfyKx6J/hX6OW80VHK9VTYv+1z1g7L6VC+li
	 4SxIqhosU2wPyBQ24vrBTBMdDCDNRptmuzhk82uYeInAnZExA5Vf5sJ8Ha6YhzHq6AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GJlAq2qyAHqvWAEj9vHHMS8q2RWxcPcnBwVTCdNSiZI=;
	b=ow03O/TZbC/Ywq0EYeYV263C5hSXsCtkOpXHfAsO4tg6gBfAhD3Qa63owHZWN0Gfl4iE
	 5zQ8Q0nLstcgSFfbrB1DUFCm5r5BNai+2CcK9TiIGydZUmlEWxvSww9baeeuonFiDBtMK
	 kpfJvOnhKYKQxdu3gpqEuVJFIFaLkz74D+nZ/689ynGE9ueKPpMGMFcm6BOw2UkaLtadR
	 VGDIe5bHGYUCbzvulBixBSDHXbyi49TedepFWbUHTylcctiPPeJ5j+6E8GtYkQ349DWM4
	 HXBLly9pO+0bxaBvhAeq/grJynWzTkkLKMfRMPFBx6sLNigOn4ZUec/dm8zVCUNJX4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki3HONuL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD08606A33F;
	Sun, 13 Dec 2026 02:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki3HONuL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797129236;
	b=cHgdfYG3dTw5XVqjlz/0XT+3xrZJafHiyPsUdXSCBLb1yOS/JJxEFX6O5BDI2AFrOTS9
	 bySdTARO3xHyiZws6duMArq2S1p00gLZEVW9r08HOfKtbwYuJY5g/TNqBWxBM89XVoPFQ
	 yKZPSMri+kuWQFrg8mARo0T9+qBxpEZ5h8YNAV7QqkwUaJHRK9johZv0UkBBrmKyzftX3
	 WZmmV4CjJjcCUgHnrMQAZ2B7yhY3rdQyvno4Ufu4pT2AkJdA0tUBJohZDSSqAmFCq9HQp
	 ibT/wH65QEcZGy29uOg6VpqxXYYWBZli28jKXKGCBO0Kgdmn4v7+RoE5CFfLrG+lA0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797129236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GJlAq2qyAHqvWAEj9vHHMS8q2RWxcPcnBwVTCdNSiZI=;
	b=yrOKfz6gETu9ps/v8ANphP6FAext9xh8PkoZGSd0iKfBUdtMMYDRpGeU6Za6JlnS/N/6
	 ey1jSOjciVeYAUMUoYQvSvnCumDJwAFjCmKxve/6a19sfmSUF2sDJow/ibf5pAoI5ZdkZ
	 w0NYyRloKLeDgaPXXqN5odbPD8yZBGipdyNiS9BRD97J/pWNrOnqiIDN4w+AVgnmds4xo
	 msnUyhfYlzyHC49GijbTeBx5Nzpa/2bBoqtoxq0t5t8wgBarVu+Wwa4/8c4pfVtnmJklR
	 R/9hVZqMQgYxkC4OfjSqACnTeUeb8SzrCrgsfalsp2XWIpLK2fDpbzhEF0JEYEWyiRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C3241F00936;
	Sun, 13 Dec 2026 02:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129236;
	bh=GJlAq2qyAHqvWAEj9vHHMS8q2RWxcPcnBwVTCdNSiZI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ki3HONuL3asfB35imVmUFoouc6LbPabQiPUygo3n/o/IMiMc4vs5rj0O3vgR0i8+V
	 NBRyulUqOLK4Abnm9nnb6G1cOZYwtBKVf4JzQYvSf47ZatLXR1spuY611VE2WwcFO2
	 8c5cAVaSzH0OnKjCPVGKWAd10wA14dWG7i01pVDLaNjqNHHRGiSuQpJ/4jb1zQluO+
	 C0MkeaxCqa/2j65LI4ha7KRQ8HkAMY/xfEIeR6kaonJIwlihOZYify3sP2/n2DiIk/
	 XKY1ugogz9lPhb+L3DKa10Uh4t2zjRgG/RCK9SkzKlqNTonY1t7EbY0JCivRcr6J5g
	 WNne2+D7gd5Qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0192531AB;
	Sun, 13 Dec 2026 02:33:54 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 09:33:54 +0700
Subject: [PATCH v2] dm cache: fix discard limits on large origins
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
Message-Id: <20261213-kbug-l2324-v2-1-242c2468865b@gmail.com>
X-B4-Tracking: v=1; b=H4sIABEEHmsC/22Nyw6CMBBFf4XM2pp2rAiu/A/DgsdQRnmYFoiG9
 N9tcWvu6iT3nruBI8vk4JpsYGllx9MYAA8J1F05GhLcBAaUmCpUKJ7VYkSPJ9QixbzJpc4o1RL
 C4GWp5fcuuxc/dkv1oHqOhtjo2M2T/exvq4q9v+JViRCirJWZOuuLvpmh5P5YTwMU3vsvtJpoF
 LYAAAA=
X-Change-ID: 20261212-kbug-l2324-629d9048e640
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Joe Thornber <ejt@redhat.com>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797129234; l=5237;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=YWr/Zi5hiHO2O2PjDCxg5BTSmzOS70bGm8Q16+ZF4Qs=;
 b=l5fniSD7srorjA9gWORHteZaQbsk/e7X9Hso/hXf6lbslJ4xzBJZVwc2ko9U+voIXwOX+exOV
 rrcpr+6bSZPDDsCUZ/qXhpL92c7xhI9nISAz9ysH90k7bqD7BvfQ28H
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
Refuse a table that needs more than 2^24 of them, in place of the
discard block size check that can no longer trigger. Every table
accepted before needs fewer. The limit bounds the bitset, which is
written bit by bit at every suspend. Removing a 16PiB test device, with
2^23 discard blocks, took about 0.6s, and a 1PiB one under 0.1s.

Tested in a KVM guest with no_discard_passdown, 256KiB cache blocks and
dm-zero origins from 1TiB to 32PiB. Above 16TiB discard_max_bytes was 0
and is now 2199023255040, and a whole-device blkdiscard marks every
discard block. A discard bitset saved with the old block size loads
correctly.

Found by a static analysis tool.

Fixes: 08b184514f65 ("dm cache: revert "prevent corruption caused by discard_block_size > cache_block_size"")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Changes in v2:
- Refuse a table that needs more than 2^24 discard blocks instead of more than INT_MAX, and state the cost of writing the discard bitset at suspend
- v1: https://lore.kernel.org/all/20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com/

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/md/dm-cache-target.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/md/dm-cache-target.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/md/dm-cache-target.c b/drivers/md/dm-cache-target.c
index 969d60cf653e..fedcb9344c91 100644
--- a/drivers/md/dm-cache-target.c
+++ b/drivers/md/dm-cache-target.c
@@ -2377,9 +2377,12 @@ static int create_cache_policy(struct cache *cache, struct cache_args *ca,
 
 /*
  * We want the discard block size to be at least the size of the cache
- * block size and have no more than 2^14 discard blocks across the origin.
+ * block size and have no more than 2^14 discard blocks across the origin,
+ * unless that needs a discard block too big for the discard granularity.
+ * Then there are more, but never more than 2^24.
  */
 #define MAX_DISCARD_BLOCKS (1 << 14)
+#define DISCARD_BLOCKS_LIMIT (1 << 24)
 
 static bool too_many_discard_blocks(sector_t discard_block_size,
 				    sector_t origin_size)
@@ -2393,7 +2396,8 @@ static sector_t calculate_discard_block_size(sector_t cache_block_size,
 	sector_t discard_block_size = cache_block_size;
 
 	if (origin_size)
-		while (too_many_discard_blocks(discard_block_size, origin_size))
+		while (too_many_discard_blocks(discard_block_size, origin_size) &&
+		       discard_block_size * 2 <= UINT_MAX >> SECTOR_SHIFT)
 			discard_block_size *= 2;
 
 	return discard_block_size;
@@ -2422,6 +2426,7 @@ static int cache_create(struct cache_args *ca, struct cache **result)
 	struct dm_target *ti = ca->ti;
 	dm_block_t origin_blocks;
 	sector_t discard_block_size;
+	sector_t discard_nr_blocks;
 	struct dm_cache_metadata *cmd;
 	bool may_format = ca->features.mode == CM_WRITE;
 
@@ -2524,14 +2529,14 @@ static int cache_create(struct cache_args *ca, struct cache **result)
 	discard_block_size =
 		calculate_discard_block_size(cache->sectors_per_block,
 					     cache->origin_sectors);
-	if (discard_block_size > U32_MAX) {
-		*error = "Discard block size exceeds 32 bits";
+	discard_nr_blocks = dm_sector_div_up(cache->origin_sectors, discard_block_size);
+	if (discard_nr_blocks > DISCARD_BLOCKS_LIMIT) {
+		*error = "Too many discard blocks";
 		r = -EOVERFLOW;
 		goto bad;
 	}
 	cache->discard_block_size = discard_block_size;
-	cache->discard_nr_blocks = to_dblock(dm_sector_div_up(cache->origin_sectors,
-							      cache->discard_block_size));
+	cache->discard_nr_blocks = to_dblock(discard_nr_blocks);
 	cache->discard_bitset = alloc_bitset(from_dblock(cache->discard_nr_blocks));
 	if (!cache->discard_bitset) {
 		*error = "could not allocate discard bitset";
@@ -3524,8 +3529,8 @@ static void set_discard_limits(struct cache *cache, struct queue_limits *limits)
 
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


