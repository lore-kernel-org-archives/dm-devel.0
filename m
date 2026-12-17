Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484482;
	b=W00lMAGWzBJTV0F0C5jZj+mbxYVXWpEJNR7PiqEF4p0kVAEV7IuY2x8jRHXer7iQC76v
	 bBETn10GPihvF5pdumQAnzdzBDEMesroIruFCU889r/ccLkck6swQVjuciVWDM5r3V+gd
	 hBE76Lcu1s/+3UfcX2ld+BMpc5ktwAHHq7Q8ypyY0kSf+aahLNGs61x3GMBguUT+b2phT
	 3/bt758JMrtGFflFoWMM7Dg4LL1iGtzAm8Y0ZDbA4O09i80NAC9AUdNOTSM3xqDmKdI47
	 MpnRQJ0l9y4fmfdn0V6726SGR7HbwEBTcUgFyqMaoca1MnPjZSy1xkyPJsgPCSTUfFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484482;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=anBYUppZAAQRTijgOxySvO9JGIjDxvOPhvTyw5ARJ78=;
	b=1NDm4VMxvnbGa0Uec18PKQO7rUKfaQz3cr2n/tP0m93ABiBTC2sE3eVs4ED+/mwUE84/
	 w9Awf4VsIqVGq3Amg3uqWhzPxLelnG3K+kni8xjqkmBPW+/nrpZ5kb2zy5qCZut3uUMEf
	 YEe1bKIFbOpdQ+a3ikDfzNlUe4Bj2cVMN2CMGmbAJN2h4zN7bR3wOymMpRyHGOFnDEwbs
	 93ibpWJx9ZYUw64uEE1HJ1XEXOYi4Bl7nmgqb81z8oztaqrmvFUuljT0MwEpheA5OvppV
	 Miacqthz/cuUm/GUVR0VcNM1LhVuyFh0/cvKzw58j7cVEuXHR7XqBX/G229dNR75HbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsKq9D4D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7311D606A329;
	Thu, 17 Dec 2026 05:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsKq9D4D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484482;
	b=0XPKn+SwvvAw/Mk+X6wC/lCsGBiA0Lt5pdu5ea272A6wkyHUYiLguTV58jFnskcQ+87W
	 U5lMW2spX1oXd4hm4inwdSCy24pXo6/VJmKppGSboUjzGBbRe07pA0vT2CrSGJhbyoHJn
	 i7dVj+NLSiWJGfo9i9xTPP23fRkQeiL+vNB6glfzR9yITYWeROQs2sgNExHlyMaeHsFRl
	 C2ITMvDLT3O69Gz2arUSeCWKWG4xEtFB8ipc5JavfwBqyvEyfyF3dndF1LC7cMX/hiixd
	 tVuL3ORMh7CWw9V9jGPiquImrr2U/DAoHk7/yUlqJnq6lLkmNxZskh5LAAsz7l/vEuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484482;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=anBYUppZAAQRTijgOxySvO9JGIjDxvOPhvTyw5ARJ78=;
	b=Bhdgk7GEEyNfZz4VTqfHQ7+IrLy4CAYDuDaGgBcLAKhmtpq5Xw+43ErbVv3cJaDMsyWm
	 n8sjEb4kIZZ4JPM/NWtuuc29BHES865A5mE+58MLwQd5dFOuPoyDVjig74PayYCIhK6pP
	 35o3ncsJLUvaemNimexuczsIiGgxFPl7E5cMLReLLPqa/hL/Dxv6fqAasy9EwJlMW5GIE
	 OhICENsITspNvCEzb8StmWcBpT1Dduqnn2lPdg8iaCuySiwdCO2rmobWhrhn/A4CKoDYP
	 T9D6v6FNxf4SJrTqR3owsfIFLsypsGDgg9I10Q6Iy5DvJ01BnJi9KZNlcUEPB0NZl+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB0301F01565;
	Thu, 17 Dec 2026 05:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484482;
	bh=anBYUppZAAQRTijgOxySvO9JGIjDxvOPhvTyw5ARJ78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=AsKq9D4DzYa2Pvvpp3/Qzq7tOQh7Tfs8FSZ5vtxIhTh6F4vrH28iGObypzJyPr2qJ
	 CCII2Bv/lSI2BFszeniqsqGLDoDFZcf+JHZE0LjEQHmg/ma5E8L0GtZyaqWFd2C0iV
	 1IgQHjECnatuY9D/LbpC82VLBMjU+gMd2aHY3qNtATedlGW5Uxt95Rj1fsSE+lKT3m
	 y/DeqCovdTJjMdE6JEZHOiVKIb2Zq5co5t6XtfciMH0dFBcbL51jIeKUKoohDI0Ozy
	 CHhPcJLVCMGBb8Exj3YqJ/hyXBoxZ33sCzBxX+qym5Rx+w/hEFBebhH/wS2+CXFYnn
	 RfGaQIjOFXqWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3749C54A7A;
	Thu, 17 Dec 2026 05:14:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2 2/2] dm-integrity: reject dirty bitmap and skip journal
 replay in inline mode
Date: Thu, 17 Dec 2026 13:14:41 +0800
Message-ID: <20261217051439.478-3-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797484479; l=3282;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=hgbwdW/9SDMQmOycshYGJKud0satMt+kKg/JFFbQyCs=;
 b=sITUzsyREFi3UCl3NMTtgQmekS3HQk2QYwJeBNMmrtB+z8nGAo0FEdWrNz8LLppb7nM1Py3lh
 +5hHV1MEpdaBjuaAs4x0UxuoRQEUC3DiezqhcfjNvXB5qeSUs3sEJM2
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In inline mode ('I'), dm_integrity_ctr() skips create_journal() and leaves
ic->journal as NULL with ic->journal_sections == 0, while
ic->n_bitmap_blocks is still non-zero and ic->journal_section_sectors is
JOURNAL_BLOCK_SECTORS.

However, neither dm_integrity_ctr() nor superblock_changed() rejects
SB_FLAG_DIRTY_BITMAP in inline mode.  If a superblock has
SB_FLAG_DIRTY_BITMAP set (either at constructor time or modified while the
device is suspended), dm_integrity_resume() calls rw_journal_sectors() to
read the bitmap into ic->journal (NULL), causing an immediate NULL pointer
dereference:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:list_get_page+0x74/0x1a0
  Call Trace:
   rw_journal_sectors+0x249/0x580
   dm_integrity_resume+0x60a/0x2040

In addition, when SB_FLAG_DIRTY_BITMAP is clear, dm_integrity_resume()
calls replay_journal(), which only skips recovery mode ('R') and not
inline mode ('I').  If dm_integrity_failed(ic) is set (e.g. after a
superblock read error), replay_journal() jumps to clear_journal and calls
init_journal(ic, s, 1, erase_seq), which accesses ic->journal[0] (NULL).

Reject SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() for inline mode, treat
SB_FLAG_DIRTY_BITMAP as immutable in superblock_changed() for inline mode,
and return early from replay_journal() when ic->mode == 'I'.

Fixes: fb0987682c62 ("dm-integrity: introduce the Inline mode")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/md/dm-integrity.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
index c6f2d42..23cef53 100644
--- a/drivers/md/dm-integrity.c
+++ b/drivers/md/dm-integrity.c
@@ -3636,7 +3636,7 @@ static void replay_journal(struct dm_integrity_c *ic)
 	bool journal_empty;
 	unsigned char unused, last_used, want_commit_seq;
 
-	if (ic->mode == 'R')
+	if (ic->mode == 'R' || ic->mode == 'I')
 		return;
 
 	if (ic->journal_uptodate)
@@ -3879,10 +3879,13 @@ static void dm_integrity_postsuspend(struct dm_target *ti)
  */
 static bool superblock_changed(struct dm_integrity_c *ic)
 {
-	const __le32 immutable_flags = cpu_to_le32(SB_FLAG_HAVE_JOURNAL_MAC |
-						   SB_FLAG_FIXED_PADDING |
-						   SB_FLAG_FIXED_HMAC |
-						   SB_FLAG_INLINE);
+	__le32 immutable_flags = cpu_to_le32(SB_FLAG_HAVE_JOURNAL_MAC |
+					     SB_FLAG_FIXED_PADDING |
+					     SB_FLAG_FIXED_HMAC |
+					     SB_FLAG_INLINE);
+
+	if (ic->mode == 'I')
+		immutable_flags |= cpu_to_le32(SB_FLAG_DIRTY_BITMAP);
 
 	return memcmp(ic->sb->magic, ic->sb_copy->magic, sizeof(ic->sb->magic)) != 0 ||
 	       ic->sb->log2_interleave_sectors != ic->sb_copy->log2_interleave_sectors ||
@@ -5285,6 +5288,11 @@ static int dm_integrity_ctr(struct dm_target *ti, unsigned int argc, char **argv
 			ti->error = "Corrupted superblock, journal_sections is not 0";
 			goto bad;
 		}
+		if (ic->sb->flags & cpu_to_le32(SB_FLAG_DIRTY_BITMAP)) {
+			r = -EINVAL;
+			ti->error = "Corrupted superblock, dirty bitmap not allowed in inline mode";
+			goto bad;
+		}
 	}
 	/* make sure that ti->max_io_len doesn't overflow */
 	if (!ic->meta_dev) {
-- 
2.43.0



