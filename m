Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496022;
	b=xl3TVKP3eLYt/YgMwATDK8T7jv6w3Xm/9Kvnr6KAC6WV4gvCnv81c6M+yYYHTVmQJdNc
	 I1HcU8wF3QbpuXEmNeEs1WaJNtPIeLWtV7iYzybERAS/AeR38TSQ8gjJmyHWm4dL2+kqh
	 t4tZULsnP3/X3KvqgijmiI10BZlVw39n3B+IU62zU3bYo4hBkle3xypyc27i2hNK/prlq
	 3ML603ZPEMRBAco8iAlGLZUeJSP7zUtooKl2ueoY8aqAzI2eVMWf8+U8ToVwErF/99XUJ
	 wd9OwKWfqLBEKpRIQtePjgQk7TeKeiogea3fKOzzkCuzpXHiRXztjrgJpKHpn2I72Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496022;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DtPOcSO+R9PSMHTSDgE5H0y4QsjCKMYBCNUVUs4MyoE=;
	b=3Wc/ZkZUJciX/9UdpUKuo4cSbKjgc6pdoR7LOkp2CPtW/O86mNTdYGfam70jmBSeVJ6p
	 AD/pNrJ7Th7VJ9X5RlNIDW7dnjrI6+8pUMyct56AJNq9BiWgiVuZTk4Bz4fYsU9XRdPFA
	 QlGI37UYtMZTlwyShb/B4r49FsMUUok9V1JusxAr/kSi3qCFVvqjpATsanLq9IJUoPFeN
	 KdMlBSCrbvMke2/DocI7PBGPYKhlv+23CTE+jnIDUo8DZZz8iboEuPD2WArHzWqcMYYkc
	 lf6fapY64vcxJ+8yiB4HdFxcRYdDvvZCbsUqwqhgpqs7PnZu2k7GOMCa1uibYB6QfvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyfTLTXG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54159606A32E;
	Thu, 17 Dec 2026 08:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyfTLTXG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797496022;
	b=sNEX5ErKdiJYhCXGhZP6gC/SGPDwt+65AVUZZAWTKQCtyEGoFxGkKA8Vxwr4vTFMTEde
	 L8aumBPa+mVr6/jug9qdENae/njQEMgfctXiashc5jdSEJIoONRI1B0+I8pNqFSosdyWw
	 pVTwQQCXFAHHpGlpAEJ00oS1ER8U9wIjXaFACln7NuVV4gK1zfQHvWlOV3+ykMf86osBC
	 E9h7NsSULOd19NPXliWByuKaINq9wr/piU4vP/vo0gp1US486Ibf/FUEzTBfAESAmsR2i
	 tBUNOjyh8rYcV+3ILj1SuEDnMwow55ALe7lwyDrnj871fuLGNLP6c8LJULDjU5QNxCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496022;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DtPOcSO+R9PSMHTSDgE5H0y4QsjCKMYBCNUVUs4MyoE=;
	b=Tq/fF9NaJlrVfIman3ufQNhNL9OP2+Kk85HY73g5j84GiYfCzRoOk7Spug21Ogi4w4OC
	 KdiH4e2SyYGGuNqRw84f74Gxppc2hP0/er73lPlm7tLWKTjEQcSsWRqPltUG26biTYQCn
	 uPYHG4s4Wz3GAXnTxe6jZ0UG5iAoMll801J8xfeXCVF1aPMg6y3qPTN90Va1IeOWc0jc5
	 16BFQ/ton5hBV3dIgfeEvZxptfxSF19OJHRckZlVmvKIVja8fAsUUjnzB+WCpdbyNTVHe
	 TiLIO2uqh/yPx0e0t9Y8MfHxahwpKh+Z46eL0aZRxF3cMby/PB0CBUwR/ndMeNvgVKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75B771F01564;
	Thu, 17 Dec 2026 08:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496022;
	bh=DtPOcSO+R9PSMHTSDgE5H0y4QsjCKMYBCNUVUs4MyoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=AyfTLTXG9pAEQOm5i2IORTrSIiNaGi/JGgp3vq9aIdWgZMlroqAgcKHWoGfV9Od9z
	 vAT6wpCKtv29dWF0aUyfn0b9ZHPiDkdBaqbfRCt7ts1LhgvU5HV0MwKZyuS2ediNDo
	 e09MsAXokiVxunoAUSErTyfef/IUX7YABxgoNZt7jwH+Lkuv5YBZHkYpTIev3KKk2u
	 eYvgNC/GJitqB0TEAJH0rdXQSdR1o7yJnWUeZCLmfZQscqEUewheUnM5DJgvcg/j8n
	 Noor4iG7I3wrijHrjl4bIa9NZfvwR7Mar1RuCxpebLi2NX46GhAhpxOMDn+NDpGeZa
	 NQ28WPpkzUa2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0004254B23;
	Thu, 17 Dec 2026 08:27:00 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] dm-integrity: validate recalc_sector alignment in
 superblock
Date: Thu, 17 Dec 2026 16:26:57 +0800
Message-ID: <20261217082656.470-2-luob87709@gmail.com>
In-Reply-To: <20261217082656.470-1-luob87709@gmail.com>
References: <20261217082656.470-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496016; l=4831;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=sZswPat7jlm25kuEK41vCB/KQ9WY8GiCyW7UVv+xdf0=;
 b=SWhs7IDVCqT2PzfaoqVTyqlJ5JDbCWmZ5OSp5up+rhMfedlMT0ahQUbKMmoO3VV5wPZBmePC7
 PUM3XJxRyi7DFpRYT4E1T2894/ux1nw7k+Y17E6t+Cpi8hsLi6r8zSI
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

When SB_FLAG_RECALCULATING is set in the on-disk superblock, dm-integrity
assumes sb->recalc_sector is aligned to ic->sectors_per_block.  With
block_size > 512 (ic->sectors_per_block > 1), neither dm_integrity_ctr()
nor dm_integrity_resume() checks this alignment.

If a crafted or corrupted superblock has SB_FLAG_RECALCULATING set with an
unaligned recalc_sector (either on initial load or after the superblock is
modified while the device is suspended), or has SB_FLAG_RECALCULATING clear
with an unaligned inactive recalc_sector when opened with the "recalculate"
option (so dm_integrity_resume() merges saved SB_FLAG_RECALCULATING into
ic->sb->flags after reloading the on-disk superblock without zeroing
recalc_sector), dm_integrity_resume() triggers immediate kernel BUG()
crashes:

- In journal, direct, or inline mode, integrity_recalc() and
  integrity_recalc_inline() pass the unaligned recalc_sector to
  add_new_range_and_wait() -> add_new_range():

    kernel BUG at drivers/md/dm-integrity.c:1226!
    RIP: 0010:add_new_range+0x2c0/0x490
    Call Trace:
     integrity_recalc+0x36c/0x1650

- In bitmap mode without SB_FLAG_DIRTY_BITMAP, dm_integrity_resume()
  passes the unaligned recalc_sector directly to block_bitmap_op():

    device-mapper: integrity: invalid bitmap access (1,7def,3,12,2)
    kernel BUG at drivers/md/dm-integrity.c:604!
    RIP: 0010:block_bitmap_op+0x501/0x610
    Call Trace:
     dm_integrity_resume+0x1804/0x2040

Fix this as follows:

- In dm_integrity_ctr(), reject an unaligned recalc_sector when
  SB_FLAG_RECALCULATING is set, unless recovery mode ('R') or
  reset_recalculate is requested (and after ic->recalculate_flag zeroes an
  inactive recalc_sector).
- In dm_integrity_resume(), zero ic->sb->recalc_sector when merging
  SB_FLAG_RECALCULATING from saved flags onto an on-disk superblock that
  lacked it (matching dm_integrity_ctr()), and validate alignment after the
  ic->mode == 'R' check whenever SB_FLAG_RECALCULATING is set and
  recalc_sector will not be reset by reset_recalculate, restoring
  ic->sb_copy and failing the device on mismatch.

Fixes: a3fcf7253139 ("dm integrity: recalculate checksums on creation")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v3:
- Skip recalc_sector alignment rejection in recovery mode ('R') in both
  dm_integrity_ctr() and dm_integrity_resume() so damaged superblocks can
  still be opened read-only for data salvage.
- Zero ic->sb->recalc_sector in dm_integrity_resume() when merging saved
  SB_FLAG_RECALCULATING onto an on-disk superblock that lacked it, and
  skip rejection when reset_recalculate resets recalc_sector to 0.

Changes in v2:
- Guard against saved SB_FLAG_RECALCULATING flags in dm_integrity_resume().

 drivers/md/dm-integrity.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index 6968e38..09e98e5 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3945,12 +3945,26 @@ static void dm_integrity_resume(struct dm_target *ti)
 		goto skip_writes;
 
 	if ((ic->sb->flags & flags) != flags) {
+		if ((flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+		    !(ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)))
+			ic->sb->recalc_sector = cpu_to_le64(0);
 		ic->sb->flags |= flags;
 		r = sync_rw_sb(ic, REQ_OP_WRITE | REQ_FUA);
 		if (unlikely(r))
 			dm_integrity_io_error(ic, "writing superblock", r);
 	}
 
+	if (unlikely((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+		     (!ic->reset_recalculate_flag ||
+		      ((ic->sb->flags & cpu_to_le32(SB_FLAG_DIRTY_BITMAP)) &&
+		       ic->mode != 'B' && dm_integrity_disable_recalculate(ic))) &&
+		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)))) {
+		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
+		DMERR("Corrupted superblock, recalc_sector is not aligned to block_size");
+		dm_integrity_io_error(ic, "superblock check", -EINVAL);
+		goto skip_writes;
+	}
+
 	if (ic->provided_data_sectors != old_provided_data_sectors) {
 		if (ic->provided_data_sectors > old_provided_data_sectors &&
 		    ic->mode == 'B' &&
@@ -5395,6 +5409,14 @@ try_smaller_buffer:
 		ic->sb->recalc_sector = cpu_to_le64(0);
 	}
 
+	if (ic->mode != 'R' && !ic->reset_recalculate_flag &&
+	    (ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+	    (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1))) {
+		ti->error = "Corrupted superblock, recalc_sector is not aligned to block_size";
+		r = -EINVAL;
+		goto bad;
+	}
+
 	if (ic->internal_hash) {
 		ic->recalc_wq = alloc_workqueue("dm-integrity-recalc",
 						WQ_MEM_RECLAIM | WQ_PERCPU, 1);
-- 
2.43.0



