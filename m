Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621485;
	b=0FSskFvwG//gykS0WyXZED/B0GD/wZxcEu4dD826NT/lWi6Mbb5xRVuQiVnBcOOR7YmO
	 24qKd88myNAyLLgq3N1G2jSFFd1YDTl61KYnVU3aPO3SnY/ishLb5JS9n2Rj1VEYVCWJ5
	 muErO/DJipqS6jNyNhVBwy3V0VVA0iS6jZrx5jbT4EpKT5sGExX8TDlNie34fHXmJ9bni
	 5QkXNSZNeEjJYnJXGP2PRy73lzIctmSSaU+aO/RzHL/4Dfv1LgQvjiOwNwSmObp24PpYV
	 uWeDHe4eI6F7wr67Z3Xgv39bxx9PHzXZq5wH35ey7vkM1Jh8mpK3s3S0B9ZlIsFElOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ak9kVTEi2kyj/V7vc8De1xw4ANd6xv9oQjRsxZNWmPA=;
	b=cruxKu12uZ6f24FhRk/zA+x9LSRnTQFB9Q7b7hWOy6Z/hrRcUV2gwedHnWL7AWgKI+Um
	 5mpbpolL9/hn+JyHNKKAteeYI1fr54LXLZK1PgkEqGcLOk3yv4VTdaoZBSiBFUxzGQ6dE
	 HiuA45DfnzhQaMLUh0kshXp4Rfpiz5LpsRTdMBQB5z5PtMM+eNrKOl9OpbfVT/30/TeUq
	 WwpqILrEAffQ2Dgt94byKDYF1wT4ezkDwkFWpkQcTYRsGbOhwLC+RBw0huJ2wyGjLhtOv
	 bmfOwutowqLrUL+Mx/ncdQE9JshCwgO7CgXVb7gG142WWQrvfNSBTzB1JT54b0X+Jtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZxqVWWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6EF606A322
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 05:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZxqVWWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CE21F00936;
	Mon,  7 Dec 2026 05:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621485;
	bh=Ak9kVTEi2kyj/V7vc8De1xw4ANd6xv9oQjRsxZNWmPA=;
	h=From:To:Cc:Subject:Date;
	b=WZxqVWWSvgo0JRdtBLLkhQe5esnyvyJ1V5KQ1+BrXD+IdOizTWUBG5ujSKseITzNf
	 rQSzbIw5HQjjprALPLMQVN6uixctNwhsEY23YnQQq7gc4V0pXPJhLVSFcM5SESVd//
	 9EGu+gbXJzx3RamFRjCF3BKRi2MCTjjv6Dy12iD3nqmIw9Wp1UDT5aIL8RbI+TiKzn
	 SRRYsacOsSEP1hLEmBba57Ln6b538A+9J8m6ZgVgafxEpzCl9+L9zY6HPjpTeGA+J2
	 WNDZNO3tPX8fuyW12ObRQzpGYstSpzRqTAfEBHnDExobOxvuJQAja6jNLgbSTpp0Lq
	 ynJggKPzeC/4A==
From: Eric Biggers <ebiggers@kernel.org>
To: dm-devel@lists.linux.dev,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>
Cc: Sami Tolvanen <samitolvanen@google.com>,
	LongPing Wei <weilongping@oppo.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] dm-verity: skip prefetch work when hash blocks are already cached
Date: Sun,  6 Dec 2026 21:25:24 -0800
Message-ID: <20261207052524.8555-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

On nearly every bio, dm-verity queues prefetch work to verify_wq, where
it's then processed by a kworker.

When the needed hash blocks are already cached, this wastes a memory
allocation and a kworker wakeup.  It always tries to prefetch an entire
cluster too, which can be much larger than what the bio actually needs.

It's especially wasteful with try_verify_in_tasklet, where the actual
verification often avoids the kworker.

Therefore, skip the prefetch work when all hash blocks the bio needs are
cached: specifically, either all needed non-root hash blocks are cached,
or all needed level-0 hash blocks are both cached and already-verified
(so higher levels won't be accessed).

Also skip it when there's nothing to prefetch.

As a side effect, the rest of a cluster is now prefetched only when a
bio needs a hash block in it that isn't cached.  That's fine, since each
cluster still gets prefetched on the first bio that accesses it.

On a Pixel 9 doing fio 4K direct random reads over UFS with a warm hash
cache (prefetch_cluster=262144 is the kernel default; 0 is used by
Android), IOPS, kernel CPU time per I/O, and context switches per I/O
improved as follows:

  Mode     PClust  Workload       IOPS (before -> after)    KCPU   Ctx
  -------  ------  -------------  ------------------------  ----  ----
  tasklet  262144  1 job, QD=1     4.7k ->   7.0k (+50%)    -75%  -27%
  tasklet  262144  1 job, QD=32   14.6k ->  46.6k (+220%)   -63%   -7%
  tasklet  262144  4 jobs, QD=16  41.8k -> 105.3k (+152%)   -61%  -61%
  tasklet  262144  32 sync thr    41.4k -> 107.0k (+158%)   -59%  -45%
  tasklet       0  1 job, QD=1     6.2k ->   7.0k (+13%)    -43%  -32%
  tasklet       0  1 job, QD=32   37.4k ->  46.9k (+26%)    -16%  -36%
  tasklet       0  4 jobs, QD=16  71.7k -> 100.2k (+40%)    -29%  -69%
  tasklet       0  32 sync thr    92.2k -> 106.8k (+16%)    -14%  -49%
  default  262144  1 job, QD=32   26.6k ->  45.0k (+69%)    -35%  -30%
  default  262144  4 jobs, QD=16  64.6k -> 100.4k (+56%)    -38%  -46%
  default  262144  32 sync thr    65.0k -> 105.6k (+63%)    -37%  -36%
  default       0  1 job, QD=32   38.2k ->  45.6k (+19%)    -14%  -31%
  default       0  4 jobs, QD=16  78.6k -> 105.8k (+35%)    -23%  -56%
  default       0  32 sync thr    90.5k -> 105.8k (+17%)    -16%  -38%

At QD=1 in try_verify_in_tasklet mode, mean latency dropped 33%
(213 -> 142 us) with prefetch_cluster=262144 and 12% (162 -> 143 us)
with prefetch_cluster=0.

Notably, skipping cached prefetches eliminates the large warm-cache
penalty that prefetch_cluster=262144 previously had relative to
prefetch_cluster=0.

With a cold hash cache, 4K direct QD=1 sequential reads (which mostly
hit cached hash blocks after the first read per hash block) improved by
+125% (tasklet, 262144), +55% (default, 262144), and +43% (tasklet, 0).
Default mode with prefetch_cluster=0 saw +2%.  128K sequential reads
improved by up to +24% with prefetch_cluster=262144, and cold-cache
random reads saw no measurable change.

On x86_64 (AMD Ryzen 9 9950X) doing the same 4-job 4K direct random
reads over NVMe with a warm hash cache, kernel CPU time per I/O dropped
by 13-59%, CPU cycles per I/O dropped by 9-42%, and context switches per
I/O dropped by 25-30%.  Cold-cache sequential reads with
prefetch_cluster=262144 also saw a 34% drop in kernel CPU time per I/O
(and +10% IOPS in try_verify_in_tasklet mode).

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 drivers/md/dm-verity-target.c | 57 +++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/md/dm-verity-target.c b/drivers/md/dm-verity-target.c
index 1906e487b20a5..2df0cffa8e4d0 100644
--- a/drivers/md/dm-verity-target.c
+++ b/drivers/md/dm-verity-target.c
@@ -749,6 +749,50 @@ static void verity_prefetch_io(struct work_struct *work)
 	kfree(pw);
 }
 
+/*
+ * Return true if all non-root hash blocks that verity_hash_for_block() will
+ * access for [block, block + n_blocks) are already in the dm-bufio cache.
+ *
+ * In-flight hash block reads are treated as uncached since dm_bufio_get()
+ * returns NULL for them.
+ */
+static bool verity_hash_blocks_cached(struct dm_verity *v, sector_t block,
+				      unsigned int n_blocks)
+{
+	for (int i = 0; i < v->levels - 1; i++) {
+		sector_t hash_block_start, hash_block_end, blk;
+		bool all_verified = true;
+
+		verity_hash_at_level(v, block, i, &hash_block_start, NULL);
+		verity_hash_at_level(v, block + n_blocks - 1, i,
+				     &hash_block_end, NULL);
+
+		for (blk = hash_block_start; blk <= hash_block_end; blk++) {
+			struct dm_buffer *buf;
+
+			if (IS_ERR_OR_NULL(dm_bufio_get(v->bufio, blk, &buf)))
+				return false;
+			if (i == 0 && all_verified) {
+				struct buffer_aux *aux =
+					dm_bufio_get_aux_data(buf);
+
+				if (!aux->hash_verified)
+					all_verified = false;
+			}
+			dm_bufio_release(buf);
+		}
+
+		/*
+		 * If all the level-0 hash blocks are cached and verified, then
+		 * verity_hash_for_block() won't access any higher levels.
+		 */
+		if (i == 0 && all_verified)
+			return true;
+	}
+	/* All the non-root hash blocks are cached. */
+	return true;
+}
+
 static void verity_submit_prefetch(struct dm_verity *v, struct dm_verity_io *io,
 				   unsigned short ioprio)
 {
@@ -756,6 +800,10 @@ static void verity_submit_prefetch(struct dm_verity *v, struct dm_verity_io *io,
 	unsigned int n_blocks = io->n_blocks;
 	struct dm_verity_prefetch_work *pw;
 
+	/* If levels <= 1 or n_blocks == 0, there is nothing to prefetch. */
+	if (v->levels <= 1 || n_blocks == 0)
+		return;
+
 	if (v->validated_blocks) {
 		while (n_blocks && test_bit(block, v->validated_blocks)) {
 			block++;
@@ -768,6 +816,15 @@ static void verity_submit_prefetch(struct dm_verity *v, struct dm_verity_io *io,
 			return;
 	}
 
+	/*
+	 * If all the hash blocks needed for this bio are already in the
+	 * dm-bufio cache, avoid the overhead of queueing prefetch work.  This
+	 * is just a heuristic; the blocks may be evicted before they are used,
+	 * in which case verification just reads them itself.
+	 */
+	if (verity_hash_blocks_cached(v, block, n_blocks))
+		return;
+
 	pw = kmalloc_obj(struct dm_verity_prefetch_work,
 			 GFP_NOIO | __GFP_NORETRY | __GFP_NOMEMALLOC | __GFP_NOWARN);
 

base-commit: 2ee78e96ca1894cbfe00eff1e4ff24a93215337f
-- 
2.98.0.rc0.2.g460126620f

