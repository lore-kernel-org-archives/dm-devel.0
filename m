Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484482;
	b=nCH7y4JV6m2XWomA0K+LvD9deb8hvxS3TIiSZ/3vOKBGIHYPIrrwUhI3etnRjQC/rEVZ
	 lSCMcOAEayy+OjmqMH3u8e3Q3Rva/E2C+W69pDn3V87+NSkWTgbxIynhZImdCbNpa/IJE
	 Ezxi38A+irYqGyuOVCcV9ADFwVdOZNwijDXVwt0GKdvJdzGqBl4Cwnaut/8hnKYMeGGP7
	 wCPsDQwKMEt8w95DWM3Jqe4cAdsQ6yhvv98oDweSNW5/ItYsRvFnoKW7k2oRDEvRKcSdU
	 s2mNE1I20ew40w7Zdi4BQua7dxlD7nJ4pmblZ8pUiIEOJGmapJPMr1ZgJZktBpKPnQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484482;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ElTCz5UK7Cl2pD0bZ31JmDgkueHo83djqVoKTcu3YfY=;
	b=2bhQiWmQvgqWV9CMLx0No1ry4lsQsLwAsT8HS90OENa2oE0FTl0q2JMrhtRY6d2mATMM
	 gvZANJ0lwyQFDx1N/jnppI56wy0fahHeZGiP3v37KsyUirvA94S53scln1WBzh1jCobVo
	 TcvtV48XLyrVbSolZavQ2VOVeY2fpnshsOGp0wB0m3IQEWOj6iQ8BfQGDP5g8PoFc8ymh
	 LZtgQ0OmLvwZ0TcJ7IrFSqGMEmLHrCUwH+zvWQMldeXC4ICJhXAn+Zu8UHdOylTMwZkJ2
	 c56w9xS/jEcqRdrA3NWxARn1UTi6HSIfgtwUYaOVixC0dtRv4lVi2xd46qJ7GAN9eeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMYi8Pc1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73077606A327;
	Thu, 17 Dec 2026 05:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMYi8Pc1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484482;
	b=IEnBNnz2ukn2ICFPq5lkf6FCPfAWLckqbYpSzQPOPjf3kVGpBC6+BsxhnFrvnuk57Xc+
	 ZhUvky1SEAYd+ZiWOnu45Qbvv/sh4ufcCWhwlehy9g4lzes6fy/JxIaYbb0Pt5qEmTdJP
	 DGJbQAJ923G7mpwoWrNb/oas4+Mn4HHi1krklZOgiL3K3LkRkSJi0uMU0dAq4Mnnw6R+q
	 UJTn55V85k/uZHqmmP3Dry+/Y2TKFEXIvfA3N8iR1w9FmFBAC+rSWIt7zXriCrjab11n3
	 D9Ngm5gXGW/g15cTQfThmsJhcpe+PdtoLZ5WvARXpvi231CVZAxxsT0gB5ljOi9f2nQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484482;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ElTCz5UK7Cl2pD0bZ31JmDgkueHo83djqVoKTcu3YfY=;
	b=kKzw/zcyM+Mn5NsdcqILWozg5uUwFLDQqJFsf0VVJyKQ25IeD1OCRjDkXIHQQkuxJjkt
	 RY/dAhsJNq/46Px5CAEzej0SHYOGRr0KPugg03GQC8QQfR45XjJ3FKveBS18rE5vMTPhq
	 WQ9H9KCtzYLw0mshH/U4UNs95eVBVxcpMnjWwyzTGVssV9fTc7xlXnApFp5P4MdtiGUGe
	 kPHWoCb59Go2EmoJBweyFco/b9lGnnXXM/gi8p3TGahRhlBhJhK1o5vXeLFLpHMpDUksF
	 owGoUlq7ELcO/8O6yUZxrudQPR+wv8Y2A0qQ/bUgH2gbG/iLMmr6WuCde9rXXPg56bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78DC41F01564;
	Thu, 17 Dec 2026 05:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484482;
	bh=ElTCz5UK7Cl2pD0bZ31JmDgkueHo83djqVoKTcu3YfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=UMYi8Pc1Yxoq/PprR5PM2RjQzMYlQ6TeNiMDk1AnzqwDeEQoXJygXVyreMyVyj0Sd
	 cCrWOMFo3UGx1+IBhlomf6cqui5zX3bLDwB9OP7gxzUiDeB6eKW92BaVxYeh8E0PnQ
	 9rfwHZ0t0rqoWonj+wt7pIJeaHZIYIArJwHigPx/YBKKBBtWITF2gfgnQ/4zpvHs81
	 F5CPsgwPauH1YkGUBD5w1OifZF4WTjo5IBda2z064slicbTa6qlXuDOtzZpY/ld0FC
	 kn07U2++BYWTlHFoOWXSjuDPOfZDcqnoXydVJqQH/MDvUyOPPdT1kTUeesmpc5NO9q
	 HzXbD28nzCHew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0729854A74;
	Thu, 17 Dec 2026 05:14:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2 1/2] dm-integrity: validate recalc_sector alignment in
 superblock
Date: Thu, 17 Dec 2026 13:14:40 +0800
Message-ID: <20261217051439.478-2-luob87709@gmail.com>
In-Reply-To: <20261217051439.478-1-luob87709@gmail.com>
References: <20261217051439.478-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797484479; l=3906;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Y71G04iEN1uubtzs5I/RJM5eP0ehmyGiqzPRr56onRY=;
 b=Q61ZI/JZkpAlgKiZ6B5te7MY8WVS8Fa0l5XnQx59iqPTbDZb1OehIvBmSUJ6UEvzz5F8bmhUa
 blhNNwxGm20DGme1SSjsTJozq1ulUg/kZsZr5AvpPfHp0OEVzHsrSx1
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
with an unaligned recalc_sector when opened with the "recalculate" option
(so dm_integrity_resume() merges saved SB_FLAG_RECALCULATING back into
ic->sb->flags after reloading the on-disk superblock),
dm_integrity_resume() triggers immediate kernel BUG() crashes:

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

Reject an unaligned recalc_sector in dm_integrity_ctr() whenever
SB_FLAG_RECALCULATING is set or ic->recalculate_flag is enabled (before
recalculate_flag clears recalc_sector in memory), and validate it again in
dm_integrity_resume() against (ic->sb->flags | flags) after re-reading the
superblock (restoring ic->sb_copy and failing the device on mismatch before
persisting saved flags).

Fixes: a3fcf7253139 ("dm integrity: recalculate checksums on creation")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Check (ic->sb->flags | flags) in dm_integrity_resume() so saved
  SB_FLAG_RECALCULATING cannot bypass the alignment check when the on-disk
  superblock has SB_FLAG_RECALCULATING clear with an unaligned recalc_sector.
- Check recalc_sector alignment in dm_integrity_ctr() before
  ic->recalculate_flag zeroes it in memory, covering both on-disk
  SB_FLAG_RECALCULATING and the "recalculate" constructor option.

 drivers/md/dm-integrity.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index 6968e38..c6f2d42 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3941,6 +3941,14 @@ static void dm_integrity_resume(struct dm_target *ti)
 		goto skip_writes;
 	}
 
+	if (unlikely(((ic->sb->flags | flags) & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
+		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)))) {
+		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
+		DMERR("Corrupted superblock, recalc_sector is not aligned to block_size");
+		dm_integrity_io_error(ic, "superblock check", -EINVAL);
+		goto skip_writes;
+	}
+
 	if (ic->mode == 'R')
 		goto skip_writes;
 
@@ -5390,6 +5398,13 @@ try_smaller_buffer:
 	DEBUG_print("	log2_buffer_sectors %u\n", ic->log2_buffer_sectors);
 	DEBUG_print("	bits_in_journal %llu\n", bits_in_journal);
 
+	if (((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) || ic->recalculate_flag) &&
+	    (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1))) {
+		ti->error = "Corrupted superblock, recalc_sector is not aligned to block_size";
+		r = -EINVAL;
+		goto bad;
+	}
+
 	if (ic->recalculate_flag && !(ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING))) {
 		ic->sb->flags |= cpu_to_le32(SB_FLAG_RECALCULATING);
 		ic->sb->recalc_sector = cpu_to_le64(0);
-- 
2.43.0



