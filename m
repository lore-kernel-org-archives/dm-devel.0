Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577076;
	b=Vnb5Just6Flm7DOKvHrOSJ62HkQ6Q1lLB6Kx8DDuQusTEKSoUugcsuvyUq29v6aqKwxu
	 KbIjDjwBkzWPbFOsPp3ixHMvhLy96HULcbP1lMnaXa1XtKr4WqrU9cShLTo21RdNljGXv
	 ELDB2Z2nc9UwcpWu116ezR53XV9kniXKGPsStVawNEzTK7Z3D2KPWq3hRGzje8PLqdz2/
	 mySra/8TK8YB5thsyxdLi6uhdQ1tSV5AE2BSfv+nMaa6A2pT22hfoVlNCZjsXBLrL5Aoj
	 NFBBoyOf5a6jsLOAg50BVHe797tSl8uwXmhlNahKXclpK6nSUkDigPxFH3Y9ZZIqq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577076;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=otgjK0qpZvmpb+DCNHTBpL++l93dW15B2uR4ipn7AY4=;
	b=TLr/wSpHeGK+/D5OXMIhIrVeR3EnjZn+Hrip4vD5h9ahZgX1Dp7m4cYb88/MoEXYvXnA
	 cC1eJj/7ZHYZhtGROi3TLR2vJk5joCGWDV8pI0DIv/h+khKjaP0BBtwbY25cSMCSXyTuR
	 aCng9UnPeHXdgdmQXwUugZ7bqpmMt2xP2JLR05ft8OAvr3GdW4Z2D73e+OksJlyFujCrT
	 zdk9aZNAWDzEbhZiYX19gYvg/Cxz2IV6Tw8KBlMOU59N9H3Zw3y4gBIFh88JGD35H6nHO
	 ejDZaXibgbEQHzpMOxKX65L6iNlciYKvZ6Imzi8/GF6JrFfvpO/mFniPFAxBSndyUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AGYTgFOL;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F5E606A6A3
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 06:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F5E606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=AGYTgFOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=otgjK0qpZvmpb+DCNHTBpL++l93dW15B2uR4ipn7AY4=;
	b=AGYTgFOLYoHOcLUfWyucDtM8l+WXdACu3dkxpJ/C4ZJpOkE1/4b/ip0LMr41N6
	5w5croms37AI3KLo/bHbICNVvw+GtYqd7zSveGPXh/uUTzFSlldWELNs/rm3e1US
	27QwQOvPjsf3LGZT4EK/R8Xw4Bwpz/bW/uFo8RY2O11zs=
From: Bilal Hashim <AeeSec@126.com>
To: Dongsheng Yang <dongsheng.yang@linux.dev>, Zheng Gu <cengku@gmail.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] dm-pcache: validate target length and subtree count
Date: Fri, 18 Dec 2026 14:57:24 +0800
Message-ID: <179757704480.21560.2185390706608628749@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PSkvCgB3P+pP2SRrHZ7GEg--.23105S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr1rXF1DuFyUtr47Zr45Awb_yoW5urW8pr
	ZxAa4rt34xXF18Xry5JF1UWw1rZ3yktay7Ja4Yy3yxuwn3CFySqry0yF4jvrWDXF95CFW3
	A3Wjvr4Uur48ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZ2-5UUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrBZvCmsk2VYuNAAA3F

In dm_pcache_ctr(), the DM target length ti->len is never validated
against the backing device size backing_dev->dev_size, while
cache->req_key_tree.subtrees[] is sized from backing_dev->dev_size in
cache_init_req_keys(). If a DM table is loaded with ti->len larger than
backing_dev->dev_size (and n_subtrees > 1), any bio targeting sectors
beyond backing_dev->dev_size indexes past the end of subtrees[] in
get_subtree(), causing a slab-out-of-bounds read/write when acquiring
cache_subtree->tree_lock and modifying the RB-tree.

In addition, cache_init_req_keys() computes n_subtrees via
DIV_ROUND_UP(cache->dev_size << SECTOR_SHIFT, PCACHE_CACHE_SUBTREE_SIZE)
and stores the result in a u32, which can overflow the shift or truncate
n_subtrees to a small value (or zero) for very large backing devices.

Fix both issues by:
1. Rejecting empty backing devices or tables with ti->len >
   backing_dev->dev_size in backing_dev_start() before allocating
   backing device mempools.
2. Computing n_subtrees in sectors using DIV_ROUND_UP_ULL() in a u64
   and returning -EINVAL if it is zero or exceeds U32_MAX.

Tested in QEMU (x86_64, KASAN) with a 512 MiB pmem cache device and an
8 MiB ramdisk backing device: loading a 16 MiB pcache target and writing
at 12 MiB reproduces a KASAN slab-out-of-bounds write in
pcache_cache_handle_req() -> do_raw_spin_unlock() before this patch, and
DM_TABLE_LOAD is cleanly rejected with -EINVAL after applying it.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/md/dm-pcache/backing_dev.c | 6 ++++--
 drivers/md/dm-pcache/cache.c       | 7 +++++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/md/dm-pcache/backing_dev.c b/drivers/md/dm-pcache/backing_dev.c
index 84b4e76..809835c 100644
--- a/drivers/md/dm-pcache/backing_dev.c
+++ b/drivers/md/dm-pcache/backing_dev.c
@@ -54,12 +54,14 @@ int backing_dev_start(struct dm_pcache *pcache)
 	struct pcache_backing_dev *backing_dev = &pcache->backing_dev;
 	int ret;
 
+	backing_dev->dev_size = bdev_nr_sectors(backing_dev->dm_dev->bdev);
+	if (!backing_dev->dev_size || pcache->ti->len > backing_dev->dev_size)
+		return -EINVAL;
+
 	ret = backing_dev_init(pcache);
 	if (ret)
 		return ret;
 
-	backing_dev->dev_size = bdev_nr_sectors(backing_dev->dm_dev->bdev);
-
 	return 0;
 }
 
diff --git a/drivers/md/dm-pcache/cache.c b/drivers/md/dm-pcache/cache.c
index f83f4e5..cfcc4cc 100644
--- a/drivers/md/dm-pcache/cache.c
+++ b/drivers/md/dm-pcache/cache.c
@@ -311,12 +311,15 @@ static int cache_segs_init(struct pcache_cache *cache)
 static int cache_init_req_keys(struct pcache_cache *cache, u32 n_paral)
 {
 	struct dm_pcache *pcache = CACHE_TO_PCACHE(cache);
-	u32 n_subtrees;
+	u64 n_subtrees;
 	int ret;
 	u32 i, cpu;
 
 	/* Calculate number of cache trees based on the device size */
-	n_subtrees = DIV_ROUND_UP(cache->dev_size << SECTOR_SHIFT, PCACHE_CACHE_SUBTREE_SIZE);
+	n_subtrees = DIV_ROUND_UP_ULL(cache->dev_size,
+				      PCACHE_CACHE_SUBTREE_SIZE >> SECTOR_SHIFT);
+	if (!n_subtrees || n_subtrees > U32_MAX)
+		return -EINVAL;
 	ret = cache_tree_init(cache, &cache->req_key_tree, n_subtrees);
 	if (ret)
 		goto err;
-- 
2.47.0

