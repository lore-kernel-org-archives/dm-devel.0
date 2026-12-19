Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797657069;
	b=hTavdCO8xoefuIyuOSpQi+OwLE7BCZufFvIVwlo76XylItmmV3d3P0eURIxxRvZmXRbe
	 s4yDEoT2ZVNPhrB5+oE/aLVVpwrx/scWsHKJ4DdpFQmskpPVzQ54cccab8Alq4Rz/shel
	 gblw4VcfQqZEworFVWw4cUMmFmt/EtjVs3hdF1aIhPAtyTCVgyhsQwSSOHaZY7A69M5W1
	 KBwhDy4cd7D8fCE12RysiLdJQsYecK4+xPqrYlHhizcdjBwaIzBKsZDnkU41UxyAnr+cg
	 643E1g8Z3kUELj+vweVbdV9pu4k792WVEwL6a7bKOyeinocThpAhOhlOJwRy8olG/nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657069;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Bn26GdMWeNpUuE+S10R54NJ9mm3McJ9NtKx1ApUEogw=;
	b=3Yz7FDBMIiSRHgS6TuLBrGrSk7pVfZ9MNoWyKR+8w+JDpdbFXYOgbNuUQ9TB1mtYOrZL
	 /bYUyxJ6pVaI/73NizUBgy+9o2l4Ld58wkh3hgQTpLKNLn/W92iU9Z3g8qvZ0PCLBnKWR
	 jgHNS71ACljihDLQSgoU73JKmn7ZH5HXq44F49HWprbzvWpfKqyFmihLIv1ULMfbtYIUV
	 JUGNGjVXcJy0H1AWqRVeAGn2z9j7ZbJt1tMP7xiiMT3JNKguvzm2XgbIFwc4XeNZFjn2p
	 t9BPvgdLadM8Cbh2I/gW2aWfXVd34CcgCezygOQH6WYs+AWN5hwgMsOvooJcIGljHMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1EZmGBQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0884A606A32F;
	Sat, 19 Dec 2026 05:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1EZmGBQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797657068;
	b=0mz0dBbhdiEEYGBgUpcnJFRGO6PNdgEGPH2mSpADBIe5nDVhQPuVm1I7fpG4z50tMX+p
	 /Untg+yNBY5O+k/Y+NhKTf+Qo3kY21o6TkqupLAYp+RzAG+YL0i5Ge4f0gipoidD5HpXC
	 GYjlrYsDC3cvEV2z2Rg3zUCjRHz0y3WY+KlxVNbv2nqR9JeOTkPd3C+x8+ZGdAe9QNF1C
	 gPN3ysWdbILNa+U2J8INaz+QsPGtQEKCOzaDg0kc0eV9MYeFhj0WoilSTtQ2n2fodf3bg
	 /6IRoEOyJa5PW5esCj2boOtRwMyu5aG/ffli1gPHwFBClC9Bya2T2vPfHQebcTVcOcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797657068;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Bn26GdMWeNpUuE+S10R54NJ9mm3McJ9NtKx1ApUEogw=;
	b=I9DoPqFmSO0uDSeeB1ay7DSTVf6753lnkzhYZYRGBebJgaQBSAIZEwd3ZQz938wavjxU
	 XZviR+KU4yYuBdCM6Tq436znfwTS2tRmhbp196fSjWr/4MhoQqpwzb/Ec6v1Aj6SfytFC
	 qw+7FDk9kBoIQNkQIqEhT+FKHOPVL6zoiMN1DQqMQMwTKrQuiz6mLCPcpxmmDkbh1/KmR
	 jYvH88soBiyYTvgKFctDxK2bPRLhYTbq8Hyt/ntzPt2ckapUImLfArBj8JQJJd4rHMq3Q
	 DJczi4r1sfqLtRbQoI3ENLbh6yn8Qymfu+lujap1RDuJdAi4Q2w4XMU8zvR1hQS3u3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3179D1F000DA;
	Sat, 19 Dec 2026 05:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657068;
	bh=Bn26GdMWeNpUuE+S10R54NJ9mm3McJ9NtKx1ApUEogw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=c1EZmGBQb4vBQFfhp2MlLLCtfVUkPMxkYHFUcb8FZu5pvMNQSW5PGBnLDAX5fgg8K
	 33kzRGj7iY3WlVibvdTV5qa3PbICGTHWklyDG8O3YxizdQuDTad+Efs+dDREjrCBeY
	 KQL4lZ0Y/VXVX6pfX4Gja4PemNwLKk54TKslSJD6XIzy+QxlTwloHlTn2VQjPBxnO9
	 FwViREiB/qC8VxmoeywvyNaaAdIE1p0vCGWdOYd04fqBN1gpRTaxFiFMe6ePteV67G
	 F3jlFp18yYyakyFjoK2PTeiqvHx4eI2fkI/h1KGy6RJLeAP+5cxW3fhmoXgGMrjY4d
	 d8ZbqyHTstFyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3302556D2;
	Sat, 19 Dec 2026 05:11:07 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Kees Cook <kees@kernel.org>, dm-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 1/2] dm-integrity: validate recalc_sector alignment in
 superblock
Date: Sat, 19 Dec 2026 13:11:03 +0800
Message-ID: <20261219051102.505-2-luob87709@gmail.com>
In-Reply-To: <20261219051102.505-1-luob87709@gmail.com>
References: <20261219051102.505-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797657062; l=5405;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=OMfuiPlpR6PVRAVIEIN1lekHTz3E+xFQlBREPh7mc+Q=;
 b=9/O65tpE8GaGpWMKMtHVLv8OzddA/bh71G8Ce0+KWJph1fscDQW125qZ+yQVRjPnLlEoL34vZ
 JEnLcSIfaIJCKgFgTp1zDJFjy18UYYgrdlh3wH/xguQreQDDtzXEBhV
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

Add a shared helper dm_integrity_recalc_sector_unaligned() and use it in
both dm_integrity_ctr() and dm_integrity_resume():

- In dm_integrity_ctr(), reject an unaligned recalc_sector when
  SB_FLAG_RECALCULATING is set and will not be reset by reset_recalculate
  (including the case where SB_FLAG_DIRTY_BITMAP prevents reset_recalculate
  in non-bitmap modes when HMAC recalculation is disabled), while skipping
  recovery mode ('R') and running after ic->recalculate_flag zeroes an
  inactive recalc_sector.
- In dm_integrity_resume(), validate alignment before persisting any saved
  flags via sync_rw_sb() (so a rejected superblock is never written back to
  disk with SB_FLAG_DISCARD_KEYED), restoring ic->sb_copy and failing the
  device on mismatch, and zero ic->sb->recalc_sector when merging saved
  SB_FLAG_RECALCULATING onto an on-disk superblock that lacked it.

Fixes: a3fcf7253139 ("dm integrity: recalculate checksums on creation")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v4:
- Rebased onto linux-next.
- Extract dm_integrity_recalc_sector_unaligned() so dm_integrity_ctr()
  also rejects SB_FLAG_DIRTY_BITMAP + reset_recalculate with disabled
  HMAC recalculation when recalc_sector >= provided_data_sectors.
- Move the alignment check in dm_integrity_resume() before sync_rw_sb()
  so a corrupted superblock is never persisted with SB_FLAG_DISCARD_KEYED.

Changes in v3:
- Skip recalc_sector alignment rejection in recovery mode ('R') and
  when reset_recalculate resets recalc_sector to 0; zero recalc_sector
  when merging saved SB_FLAG_RECALCULATING onto an on-disk superblock.

Changes in v2:
- Guard against saved SB_FLAG_RECALCULATING flags in dm_integrity_resume().

 drivers/md/dm-integrity.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index b83bdde..23fdcb1 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3913,6 +3913,21 @@ static bool dm_integrity_may_recalc_dirty_bitmap(struct dm_integrity_c *ic)
 	return true;
 }
 
+static bool dm_integrity_recalc_sector_unaligned(struct dm_integrity_c *ic)
+{
+	if (!(ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)))
+		return false;
+
+	if (ic->reset_recalculate_flag &&
+	    !((ic->sb->flags & cpu_to_le32(SB_FLAG_DIRTY_BITMAP)) &&
+	      ic->mode != 'B' &&
+	      (!ic->internal_hash || dm_integrity_disable_recalculate(ic))))
+		return false;
+
+	return (le64_to_cpu(ic->sb->recalc_sector) &
+		(ic->sectors_per_block - 1)) != 0;
+}
+
 static void dm_integrity_resume(struct dm_target *ti)
 {
 	struct dm_integrity_c *ic = ti->private;
@@ -3954,7 +3969,17 @@ static void dm_integrity_resume(struct dm_target *ti)
 		goto skip_writes;
 	}
 
+	if (unlikely(dm_integrity_recalc_sector_unaligned(ic))) {
+		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
+		DMERR("Corrupted superblock, recalc_sector is not aligned to block_size");
+		dm_integrity_io_error(ic, "superblock check", -EINVAL);
+		goto skip_writes;
+	}
+
 	if ((ic->sb->flags & flags) != flags) {
+		if ((flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+		    !(ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)))
+			ic->sb->recalc_sector = cpu_to_le64(0);
 		ic->sb->flags |= flags;
 		r = sync_rw_sb(ic, REQ_OP_WRITE | REQ_FUA);
 		if (unlikely(r))
@@ -5430,6 +5455,12 @@ try_smaller_buffer:
 		goto bad;
 	}
 
+	if (ic->mode != 'R' && dm_integrity_recalc_sector_unaligned(ic)) {
+		ti->error = "Corrupted superblock, recalc_sector is not aligned to block_size";
+		r = -EINVAL;
+		goto bad;
+	}
+
 	ic->bufio = dm_bufio_client_create(ic->meta_dev ? ic->meta_dev->bdev : ic->dev->bdev,
 			1U << (SECTOR_SHIFT + ic->log2_buffer_sectors), 1, 0, NULL, NULL, 0);
 	if (IS_ERR(ic->bufio)) {
-- 
2.43.0



