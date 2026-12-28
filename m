Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479883;
	b=uD568goRu4kwDtQHnEv9N4ItDMIP0frf6Lp3rIhPyBLbDQMp/o4ZBkYiB1l3K/9Y6n4k
	 Jgq8dShS7wrM9eHF4dILteumkoMLxMaUcVhtea087hjIgV5pYh4cENQphIz5nebmf7sj5
	 jkDQNK9O1DQqY+XrFI72mu6EfDMXFEx14wsYkfMJn2w+qzs8lLV78008jU6tJP6x5wU+X
	 bAq3TX6APJPEYguSKyho8ge+EiBQ52Cb0jPGShjlPCBCmYfSEeOcFeKP4S98Byewd/laX
	 zFZvQx95YLV01QNJm3o7wYaXf4An1CKtMHMW6AFMOv/xNZkrltuDcAH9pO3WN9PeLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6372tmTxLTWE1JwcZN4jDiJkJszA3alyucDkQ0halQA=;
	b=d607kX2nIdp1+RGIMnk+lcueCxiCEt5SVXSUqtEn/Hd5R4HNKFSL8LvXOQQSTXRpEBKV
	 vbnHQjxdRwqD59A1bJTuPsQ5giN/Vx9+l2IgNnq+5EsLq7Vg4LbAh0gmYEWT/XZtQ2ffo
	 VeMJjWg5PvXawxbTKs2IxbIcr9J7DGXzVX41LXW8QlQS4Tc1v+0+LqrHOAlNspcOtFOwl
	 oH7EGMpniXcRYEN7rcfvVuXjqCNMC5I2sU3PsAHg7qXXT7dmXOuluAaTUyK4+N/hJL2xg
	 H6b0nwwRmSiNv07NjPRbikj45Swwx1SXh1NhgJHa+Na0BF3qCfmDlOoMyhHNdn3mOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHkOiR4V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660BD606A31F;
	Mon, 28 Dec 2026 17:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHkOiR4V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194E81F000DA;
	Mon, 28 Dec 2026 17:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479883;
	bh=6372tmTxLTWE1JwcZN4jDiJkJszA3alyucDkQ0halQA=;
	h=From:To:Cc:Subject:Date;
	b=NHkOiR4VBxvtEyEF8J73ZbcXQwOlnVYAChuuRq1qITV5OLB939aD47D1FFwOxDTSR
	 rJSLtSAAiQm0qszcdmhH23D2NDq3WzyD8YraUOyLlDNdSDEAtB67ooOB7H/BDFLfep
	 f6FQLrcWgiqimlTpfJ0M6fozR2u8Q8Ga/31/+pXKr9LPHH55kSzeD+UvzpOD57U2n4
	 qXCU4tstyUsWVajhYIP3GP6hOZEOFM5zgkE+OL500RuKeOi6UliwWlgpDOwJ/pZR9Q
	 zAdRWjwvibtGz302ClwPdnCPI482f0NVmC1v/e8QeZBxXCThumVqeyoHSXyt74cmJM
	 ckbJRL26INuFA==
From: Sasha Levin <sashal@kernel.org>
To: Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Joe Thornber <ejt@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] dm-bufio: make drop_buffers() wait for the reads of a no-sleep client
Date: Mon, 28 Dec 2026 12:44:40 -0500
Message-ID: <20261228174441.506698-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

dm-verity prefetches hash blocks without waiting for them. With
try_verify_in_tasklet and a slow hash device, such a read can still be
in flight when the device is suspended or removed, and dm-bufio takes
its buffer for a leak:

  WARNING: drivers/md/dm-bufio.c:2343 at warn_leak+0xc9/0x150, CPU#1: dmsetup/421
  device-mapper: bufio: leaked buffer 2, hold count 0, list 0

On removal dm_bufio_client_destroy() then frees the client under the
read and leaks the buffer and its slab cache. If the read went through
dm-io, its completion uses the freed dm-io client. This was seen with
8 MiB hash blocks, and with 4 KiB blocks when the bio allocation failed:

  BUG: KASAN: slab-use-after-free in mempool_free_bulk+0x517/0x650
  Read of size 4 at addr ff110000058439cc by task ksoftirqd/0/15
  Call Trace:
   mempool_free_bulk+0x517/0x650
   mempool_free+0x40/0xe0
   bio_free+0x133/0x250
   endio+0xa3/0x110
   clone_endio+0x1c1/0x5e0
   blk_update_request+0x2e2/0xcb0
  Freed by task 424:
   kfree+0x165/0x500
   dm_bufio_client_destroy+0x4ea/0x610
   verity_dtr+0xc5/0x2b0
   dm_table_destroy+0x15e/0x3b0

dm_bufio_prefetch() leaves such reads behind with nobody holding their
buffers, and dm-verity prefetches a cluster of hash blocks for a read.
For a normal client drop_buffers() waits for them in
__make_buffer_clean(). A client with DM_BUFIO_CLIENT_NO_SLEEP cannot do
that with its spinlock held, so __get_unclaimed_buffer() skips a buffer
that is being read, and drop_buffers() takes it for a leak.

Take these buffers out of the cache as well and wait for the read with
the lock dropped. Both callers can sleep.

Found with slockdep, a static lock-order checker.

Fixes: e3a7c2947b9e ("dm bufio: fix some cases where the code sleeps with spinlock held")
Fixes: 2de510fccbca ("dm-verity: fix prefetch-vs-suspend race")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/md/dm-bufio.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/md/dm-bufio.c b/drivers/md/dm-bufio.c
index 3b66cf1cb9319..5d719c8b681b8 100644
--- a/drivers/md/dm-bufio.c
+++ b/drivers/md/dm-bufio.c
@@ -2352,6 +2352,12 @@ static enum it_action warn_leak(struct dm_buffer *b, void *context)
 	return IT_NEXT;
 }
 
+/* __evict_pred() has tested the hold count. */
+static enum evict_result is_unclaimed(struct dm_buffer *b, void *context)
+{
+	return ER_EVICT;
+}
+
 static void drop_buffers(struct dm_bufio_client *c)
 {
 	int i;
@@ -2370,6 +2376,20 @@ static void drop_buffers(struct dm_bufio_client *c)
 	while ((b = __get_unclaimed_buffer(c)))
 		__free_buffer_wake(b);
 
+	/*
+	 * A no-sleep client can't wait for a read with its spinlock held, so
+	 * __get_unclaimed_buffer() skipped the buffers that are being read.
+	 * Take them out of the cache and wait with the lock dropped.
+	 */
+	if (static_branch_unlikely(&no_sleep_enabled) && c->no_sleep) {
+		while ((b = cache_evict(&c->cache, LIST_CLEAN, is_unclaimed, NULL))) {
+			dm_bufio_unlock(c);
+			wait_on_bit_io(&b->state, B_READING, TASK_UNINTERRUPTIBLE);
+			dm_bufio_lock(c);
+			__free_buffer_wake(b);
+		}
+	}
+
 	for (i = 0; i < LIST_SIZE; i++) {
 		bool warned = false;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

