Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181427;
	b=2tV6Fqpidzcj/c0bWnl+aBoLERDi5nIvsZ/eCD33kdorQyPOPRFbZPFk643H5Q/Thqwm
	 d/skYAuzSIVfm2B7XfoxSHPcQGFVnaAOP2+7s4FOoRw9eSiEySY7nxbcb6KnIQlaktKKO
	 +aeLGdIqMs6Wq1WkEepa6z0PftNmy0SC95m04keBS4Sjv5HOwxz7hAIWMK/E+t0xoKHsU
	 UuY4ZJwKnl/MAjyl758MDSasdJqavyZKp6/TWn9I2XM2fX05BQ1crg8eI3wkkL/kDck4U
	 2u2ZSxeKh7s2jid4RISTFAEPaf0gXHEgRppAHVp5xr3s5uyxOTOgt8JauGnDGAL25Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jzYwFbPrnR8KOUlWgHtgyTi9Gta+NTnRUgRwp8l7T/Q=;
	b=sH08vB2+aAon/37RaXc3pxnCYdOU3iQ8sa3C3PHgSKMxtahaSVhhGQ17mL559ig3txDH
	 k38bivr+pfa/i3S8fH4CP4a4Ro7Hdy9pYRUWHCGk9/tUEKwKSOs/w66sPSbt/SKkTxIU6
	 +JByMFABdXADYSm5Q5BaTcBd+tgBEjLWQE/LDClwEYoFhbjUUEo/14hc0BNOx6cZNaSbX
	 F3vnX9owGunFMFfapGv2BFjXbiAwTdywJxlIrK+YZfz4Zkxv7vwgHcVT6WleMPvAeeEMQ
	 scp5ImfeDGkmD93Nqy/cr4bG4/L0lm+yw5K3UuHoM/FLWMuZAp4hWN/Fsmn//cxxJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnb3kA+0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0F9606A32F
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 03:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnb3kA+0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7946804f8f.2
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 19:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181425; x=1796786225; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzYwFbPrnR8KOUlWgHtgyTi9Gta+NTnRUgRwp8l7T/Q=;
        b=vnb3kA+0wL33cnWFY6alCVQ+sHU3GHNbuVC90limbRWUHZ01PWX6RNwHRDNElw0g0C
         sFTXXUYsYvOBOBZaqYEfv8/krAKvojx+9jH3BTScGoVtU89And6gC4IXMXnfnET2r3DK
         qjAnDZHS0npBDGIZRm3rYNtC044HWEG5kIKAExU3nPLlVJKrcTD1lvNBMIiALHENIIF1
         KEW9GGGu9ITQnBT1493BJ84bMNweZ1m0MHvVGwADxjALhMQZmuMlOMNwxtdl0h7VIXUm
         7mfJZYEuzwy+/Mog/xY7KESe0Ru1/w4CZQ7BfEbWD1n8WRUA66WEafQE+WXrHlu9nhUb
         dyOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181425; x=1796786225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzYwFbPrnR8KOUlWgHtgyTi9Gta+NTnRUgRwp8l7T/Q=;
        b=VgIv9bu3tiriotPjxLNUXJL51C0+bwDPPnUtwOVeA60MSccllB6NctukMGMGHHzQ6L
         gg13/KMKmfuBh8ARzGazPiodDJx2k4DYZzdPJEQjx/HcOEEpxxenItUGTlhBOAPIo07Q
         /u7O/jRmOlh6/kP5nTulbm1MIaU7HZ1VQpYK9oOuLNvSYfqbzScdZ0WoRcJsc9qLR5hO
         h+n+mACzCmxyPuZZhRfAXfbTHoENh42T8mp+MgEk6RHeYTRo1rQkrtCGmEP/ZsmFzM/b
         o2AIAYX//yYw24LysQmCMJWcL2gZdwgJBr3077yjKuT2DBHDfd0uHNjBsd27st3Ed3Vq
         7viA==
X-Forwarded-Encrypted: i=1; AL+hErHUKJmW3ILNsgCsaihXR6ISXyoYXTrRg1acV9rgInmHrWuhXYJJs32paI3StDzzmFsRe5t2Ll9k6g==@lists.linux.dev
X-Gm-Message-State: APuU4Z88OeHXNhrguW0ZhKApU39fvG0sCNUeGD4g6VdTa8VWI5yA3aOK
	f2I6bBNZMLZIM4dxKpTcRrDUUIZBcJBvAUKgqi9pRY6gY3u64mY+4pXX
X-Gm-Gg: AZFdTZeblukEKpH8Z/xnDuNEIYkFjv1cGXiZ/HfK5hwsNp9cpmYKVkRGlWgeVq8Pu2M
	bQpwGwTtm3CmTKyY1gPtN3cfi2q6aZPWQu92EoBoZvhVvTXGl0tkLraC+Dn35WKjTAaJXxq5Uan
	JnBW6QkXXybko4XYNuI+llBbLPmXmj80x2b1aa5gCRVsTtdC1f8uF6eTr0TbBhHFwe9y5gydTS8
	U9+hNQHovmf8N7EISW66vPn8aW4d2i0nfSFA6HFpLc3em4S5uM3KnojdlbAipdoV+gjzesK2Gaf
	oJrq4ZilGB0WNBZQdiKTzBh+1MbRy4n8EnnWY+yqGGmXOxxbK1DyeiEnvqgi3/IvweiCxRaQ8hT
	niUyKL8LrZUlPggWCYkY1dnGFXrIGIhzsCeHrERReuOliDC9TtchPyEtZqk0Wcu+5ZlXApigIf5
	Wpz+rPuML8rrDdEzMWZG4H3IGc6nmXPi6zAXTPxNeQd2lRF53LCjXAB/xwsOhTjLmOSTiJsnIyD
	MoApa0f1Tuj2Q75cMbs+yzXthUHR9It2gSck0VbqeUTxHeX4GYE5EP8NqPOJOTtaZ+lfHj7aiBR
	uKyRUU8MqpJXIh2DHFN7h2Ocwmf+M7svkegpr40=
X-Received: by 2002:a5d:64c8:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4abaab633c7mr82368934f8f.1.1796181425372;
        Tue, 01 Dec 2026 19:17:05 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Matthew Sakai <msakai@redhat.com>,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-bcache@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-raid@vger.kernel.org
Subject: [RFC PATCH v2 04/13] md: Remove compile-time PAGE_SIZE use in md, dm and bcache
Date: Wed,  2 Dec 2026 03:16:25 +0000
Message-ID: <20261202031647.1690622-5-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE and PAGE_SHIFT are
not compile-time constants, so they cannot size arrays, appear in #if
or initialise static const data.

- raid1/raid10: add RESYNC_PAGES_MAX, based on PAGE_SIZE_MIN, and use it
  for struct resync_pages and the page_len array in process_checks().
- raid5: introduce RAID5_VAR_STRIPE_SIZE, defined unless both
  PAGE_SIZE_MIN and PAGE_SIZE_MAX equal DEFAULT_STRIPE_SIZE, and use it
  in place of "PAGE_SIZE != DEFAULT_STRIPE_SIZE" in the #if checks.
- bcache: make the dump_iterator buffer a flexible array and allocate a
  full PAGE_SIZE for it.
- dm-switch: the argument limits depend on KMALLOC_MAX_SIZE, so the
  dm_arg array in switch_ctr() can no longer be static const.
- dm-writecache: compute BITMAP_GRANULARITY with max_t() instead of #if.
- dm-vdo: make MAX_BLOCKS_PER_VIO a macro rather than an enum member and
  check VDO_BLOCK_SIZE against PAGE_SIZE_MIN.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/md/bcache/debug.c    |  4 ++--
 drivers/md/dm-switch.c       |  2 +-
 drivers/md/dm-vdo/data-vio.c |  2 +-
 drivers/md/dm-vdo/vio.h      |  4 +---
 drivers/md/dm-writecache.c   |  6 +-----
 drivers/md/raid1-10.c        |  3 ++-
 drivers/md/raid1.c           |  2 +-
 drivers/md/raid5.c           | 18 +++++++++---------
 drivers/md/raid5.h           | 13 ++++++++-----
 9 files changed, 26 insertions(+), 28 deletions(-)

diff --git a/drivers/md/bcache/debug.c b/drivers/md/bcache/debug.c
index 2691a5da3368..4c8668a701e5 100644
--- a/drivers/md/bcache/debug.c
+++ b/drivers/md/bcache/debug.c
@@ -157,10 +157,10 @@ void bch_data_verify(struct cached_dev *dc, struct bio *bio)
 /* XXX: cache set refcounting */
 
 struct dump_iterator {
-	char			buf[PAGE_SIZE];
 	size_t			bytes;
 	struct cache_set	*c;
 	struct keybuf		keys;
+	char			buf[];
 };
 
 static bool dump_pred(struct keybuf *buf, struct bkey *k)
@@ -208,7 +208,7 @@ static int bch_dump_open(struct inode *inode, struct file *file)
 	struct cache_set *c = inode->i_private;
 	struct dump_iterator *i;
 
-	i = kzalloc_obj(struct dump_iterator);
+	i = kzalloc_flex(*i, buf, PAGE_SIZE);
 	if (!i)
 		return -ENOMEM;
 
diff --git a/drivers/md/dm-switch.c b/drivers/md/dm-switch.c
index e5b507b4fa7b..9eed3f3a4db2 100644
--- a/drivers/md/dm-switch.c
+++ b/drivers/md/dm-switch.c
@@ -252,7 +252,7 @@ static void switch_dtr(struct dm_target *ti)
  */
 static int switch_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 {
-	static const struct dm_arg _args[] = {
+	const struct dm_arg _args[] = {
 		{1, (KMALLOC_MAX_SIZE - sizeof(struct switch_ctx)) / sizeof(struct switch_path), "Invalid number of paths"},
 		{1, UINT_MAX, "Invalid region size"},
 		{0, 0, "Invalid number of optional args"},
diff --git a/drivers/md/dm-vdo/data-vio.c b/drivers/md/dm-vdo/data-vio.c
index 370d4239ba31..fe0329354cfb 100644
--- a/drivers/md/dm-vdo/data-vio.c
+++ b/drivers/md/dm-vdo/data-vio.c
@@ -785,7 +785,7 @@ static int initialize_data_vio(struct data_vio *data_vio, struct vdo *vdo)
 	struct bio *bio;
 	int result;
 
-	BUILD_BUG_ON(VDO_BLOCK_SIZE > PAGE_SIZE);
+	BUILD_BUG_ON(VDO_BLOCK_SIZE > PAGE_SIZE_MIN);
 	result = vdo_allocate_memory(VDO_BLOCK_SIZE, 0, "data_vio data",
 				     &data_vio->vio.data);
 	if (result != VDO_SUCCESS)
diff --git a/drivers/md/dm-vdo/vio.h b/drivers/md/dm-vdo/vio.h
index 7a8a6819aec4..2beedaba89e5 100644
--- a/drivers/md/dm-vdo/vio.h
+++ b/drivers/md/dm-vdo/vio.h
@@ -17,9 +17,7 @@
 #include "types.h"
 #include "vdo.h"
 
-enum {
-	MAX_BLOCKS_PER_VIO = (BIO_MAX_VECS << PAGE_SHIFT) / VDO_BLOCK_SIZE,
-};
+#define MAX_BLOCKS_PER_VIO ((BIO_MAX_VECS << PAGE_SHIFT) / VDO_BLOCK_SIZE)
 
 struct pooled_vio {
 	/* The underlying vio */
diff --git a/drivers/md/dm-writecache.c b/drivers/md/dm-writecache.c
index 6f977fb8c939..40643f982b94 100644
--- a/drivers/md/dm-writecache.c
+++ b/drivers/md/dm-writecache.c
@@ -31,11 +31,7 @@
 #define MAX_AGE_UNSPECIFIED		-1UL
 #define PAUSE_WRITEBACK			(HZ * 3)
 
-#define BITMAP_GRANULARITY	65536
-#if BITMAP_GRANULARITY < PAGE_SIZE
-#undef BITMAP_GRANULARITY
-#define BITMAP_GRANULARITY	PAGE_SIZE
-#endif
+#define BITMAP_GRANULARITY	max_t(int, 65536, PAGE_SIZE)
 
 #if IS_ENABLED(CONFIG_ARCH_HAS_PMEM_API) && IS_ENABLED(CONFIG_FS_DAX)
 #define DM_WRITECACHE_HAS_PMEM
diff --git a/drivers/md/raid1-10.c b/drivers/md/raid1-10.c
index 341a9785e3f2..919de6611ee3 100644
--- a/drivers/md/raid1-10.c
+++ b/drivers/md/raid1-10.c
@@ -2,6 +2,7 @@
 /* Maximum size of each resync request */
 #define RESYNC_BLOCK_SIZE (64*1024)
 #define RESYNC_PAGES ((RESYNC_BLOCK_SIZE + PAGE_SIZE-1) / PAGE_SIZE)
+#define RESYNC_PAGES_MAX ((RESYNC_BLOCK_SIZE + PAGE_SIZE_MIN-1) / PAGE_SIZE_MIN)
 
 /* when we get a read error on a read-only array, we redirect to another
  * device without failing the first device, or trying to over-write to
@@ -21,7 +22,7 @@
 /* for managing resync I/O pages */
 struct resync_pages {
 	void		*raid_bio;
-	struct page	*pages[RESYNC_PAGES];
+	struct page	*pages[RESYNC_PAGES_MAX];
 };
 
 struct raid1_plug_cb {
diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c6d5..9cd66dbee221 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -2252,7 +2252,7 @@ static void process_checks(struct r1bio *r1_bio)
 		struct page **ppages = get_resync_pages(pbio)->pages;
 		struct page **spages = get_resync_pages(sbio)->pages;
 		struct bio_vec *bi;
-		int page_len[RESYNC_PAGES] = { 0 };
+		int page_len[RESYNC_PAGES_MAX] = { 0 };
 		struct bvec_iter_all iter_all;
 
 		if (sbio->bi_end_io != end_sync_read)
diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a..0bbdd786b196 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -463,7 +463,7 @@ static struct stripe_head *get_free_stripe(struct r5conf *conf, int hash)
 	return sh;
 }
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 static void free_stripe_pages(struct stripe_head *sh)
 {
 	int i;
@@ -527,7 +527,7 @@ static void shrink_buffers(struct stripe_head *sh)
 	int i;
 	int num = sh->raid_conf->pool_size;
 
-#if PAGE_SIZE == DEFAULT_STRIPE_SIZE
+#ifndef RAID5_VAR_STRIPE_SIZE
 	for (i = 0; i < num ; i++) {
 		struct page *p;
 
@@ -550,7 +550,7 @@ static int grow_buffers(struct stripe_head *sh, gfp_t gfp)
 	int i;
 	int num = sh->raid_conf->pool_size;
 
-#if PAGE_SIZE == DEFAULT_STRIPE_SIZE
+#ifndef RAID5_VAR_STRIPE_SIZE
 	for (i = 0; i < num; i++) {
 		struct page *page;
 
@@ -2353,7 +2353,7 @@ static void raid_run_ops(struct stripe_head *sh, unsigned long ops_request)
 
 static void free_stripe(struct kmem_cache *sc, struct stripe_head *sh)
 {
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 	kfree(sh->pages);
 #endif
 	if (sh->ppl_page)
@@ -2385,7 +2385,7 @@ static struct stripe_head *alloc_stripe(struct kmem_cache *sc, gfp_t gfp,
 				return NULL;
 			}
 		}
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 		if (init_stripe_shared_pages(sh, conf, disks)) {
 			free_stripe(sc, sh);
 			return NULL;
@@ -2596,7 +2596,7 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 		osh = get_free_stripe(conf, hash);
 		unlock_device_hash_lock(conf, hash);
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 	for (i = 0; i < osh->nr_pages; i++) {
 		nsh->pages[i] = osh->pages[i];
 		osh->pages[i] = NULL;
@@ -2655,7 +2655,7 @@ static int resize_stripes(struct r5conf *conf, int newsize)
 		nsh = list_entry(newstripes.next, struct stripe_head, lru);
 		list_del_init(&nsh->lru);
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 		for (i = 0; i < nsh->nr_pages; i++) {
 			if (nsh->pages[i])
 				continue;
@@ -7173,7 +7173,7 @@ raid5_show_stripe_size(struct mddev  *mddev, char *page)
 	return ret;
 }
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 static ssize_t
 raid5_store_stripe_size(struct mddev  *mddev, const char *page, size_t len)
 {
@@ -7711,7 +7711,7 @@ static struct r5conf *setup_conf(struct mddev *mddev)
 		goto abort;
 
 	conf->mddev = mddev;
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 	conf->stripe_size = DEFAULT_STRIPE_SIZE;
 	conf->stripe_shift = ilog2(DEFAULT_STRIPE_SIZE) - 9;
 	conf->stripe_sectors = DEFAULT_STRIPE_SIZE >> 9;
diff --git a/drivers/md/raid5.h b/drivers/md/raid5.h
index 94b3e2c947ba..0f87b58a9a61 100644
--- a/drivers/md/raid5.h
+++ b/drivers/md/raid5.h
@@ -197,6 +197,9 @@ enum reconstruct_states {
 };
 
 #define DEFAULT_STRIPE_SIZE	4096
+#if PAGE_SIZE_MIN != DEFAULT_STRIPE_SIZE || PAGE_SIZE_MAX != DEFAULT_STRIPE_SIZE
+#define RAID5_VAR_STRIPE_SIZE
+#endif
 struct stripe_head {
 	struct hlist_node	hash;
 	struct list_head	lru;	      /* inactive_list or handle_list */
@@ -249,7 +252,7 @@ struct stripe_head {
 		enum sum_check_flags zero_sum_result;
 	} ops;
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 	/* These pages will be used by bios in dev[i] */
 	struct page	**pages;
 	int	nr_pages;	/* page array size */
@@ -480,7 +483,7 @@ struct disk_info {
 
 #define NR_STRIPES		256
 
-#if PAGE_SIZE == DEFAULT_STRIPE_SIZE
+#ifndef RAID5_VAR_STRIPE_SIZE
 #define STRIPE_SIZE		PAGE_SIZE
 #define STRIPE_SHIFT		(PAGE_SHIFT - 9)
 #define STRIPE_SECTORS		(STRIPE_SIZE>>9)
@@ -578,7 +581,7 @@ struct r5conf {
 	int			raid_disks;
 	int			max_nr_stripes;
 	int			min_nr_stripes;
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 	unsigned long	stripe_size;
 	unsigned int	stripe_shift;
 	unsigned long	stripe_sectors;
@@ -696,7 +699,7 @@ struct r5conf {
 	int			ctx_size;
 };
 
-#if PAGE_SIZE == DEFAULT_STRIPE_SIZE
+#ifndef RAID5_VAR_STRIPE_SIZE
 #define RAID5_STRIPE_SIZE(conf)	STRIPE_SIZE
 #define RAID5_STRIPE_SHIFT(conf)	STRIPE_SHIFT
 #define RAID5_STRIPE_SECTORS(conf)	STRIPE_SECTORS
@@ -784,7 +787,7 @@ static inline int algorithm_is_DDF(int layout)
 	return layout >= 8 && layout <= 10;
 }
 
-#if PAGE_SIZE != DEFAULT_STRIPE_SIZE
+#ifdef RAID5_VAR_STRIPE_SIZE
 /*
  * Return offset of the corresponding page for r5dev.
  */
