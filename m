Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482507;
	b=LTV1YOLfjXErXD0yLfNxZXj5UZqSMkLiM4LeyH/I0uBBUou1SMKuwxELvJUFroi1TqER
	 x2vfPMIO+QrOevjA7fLdRz/RZ8Lkj3WIFZ+eoHAmSgskk2YstT4+V2mPPIZL1UUhSN4s9
	 H1cUTaGF0qcjCdT0fIBniUdWQd2HGw1eISRmSrKa4Z4PR9E7CN0my8uQ5xJGN88HUBLp7
	 4U0AhJ2qyOUyW0bnQpymJE+2ItvRQcIsNyQfgzVdzRusNVH1hW1e/iw5WyYuqbQGFeGqz
	 GYdkvSRRHL62ug4TpGuFuYiRgcViVc5Qb3BR2KVNGHiZlAhN17nUWD4URs7S91Df+VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482507;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XFLAGH4C2iS8ijs2iifFINy4aRCmV1LiYw0JVlRN1Uo=;
	b=MvPHsmgv8t6OakIUOzkCwH7TE/HCsBaswQMBiJOvDd3j7EcRr6Ms9Y6aAUXqoFMiT888
	 T0Je3xdOR16EuwhlhsLTPQ7bUOvIGZHQTtx3Jq4RbuQVN5Yi9QKFhSu8Yd+eV4ng+hKUh
	 309EdLD2wIxeP6XrBDw7wUEpyQTIbjEzZx4elu5HVpXhF6JGE8ufaIDagKWUaR5cl5aXp
	 1YnyDfSNwFUDLHX0vKmiwqzFbiFOCxHKEMsWT/PTILA4NjKwddjCJexpb0g/q/D6721yp
	 7SOEK58g0scXUWljjEVQPeg0CAyP0vIZRAJic7zXeE3FrIq6MvRj7wjVwwBlZovc5IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi07sTjO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77DB606A32A;
	Thu, 17 Dec 2026 04:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bi07sTjO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797482507;
	b=3ZaJJASeKoKPafLzO3gvOfFXlGvHAa7tOH2B7qJVZAoXutQUu57Tl7VnIXqdcW17HFgt
	 a1r22yyuO99D54cOlcvd1mQzuwzBVoqtkQ8/WnnoPJdCtPiy3LuvaeVRSuYyDD+kIBcgf
	 W7EeoE1h0JvYQh6dRZDhKgFcPA2juB5Vqoj/b0V2Rd4FeLR8AE3YxA+c+x06vThMi93HM
	 v+1QdxFvPKFGPcBwk2H09xqOJ8oPPVFpeXI+HnNvBfD5Xl8ht8nzf+jYD5AfAe/G/75qk
	 amyzRfy1GaCCR+hshhNvJ2heagSMNB73tv2K/7HukZyt0a0qVbPK6Q+gCbGiY/vW+pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797482507;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XFLAGH4C2iS8ijs2iifFINy4aRCmV1LiYw0JVlRN1Uo=;
	b=RVnProZWMao/ys1kmHR/ttynszozlxygyEUHCDzQvHDbyVjKrnDiG5uO9MPfn2G2t+Gb
	 CYlgcNm5rTLyaoidlzNDkp8fK9QTKGt05XhFXWKTAB+SxRPymOO6rradO+JZ80J/S5+dI
	 pSfat4ZzDbM8jS+s5AIPL9kmaoRV/PhHcX7Kt7slygC1ryXZWt8zchOfcw+xjneOXk5yv
	 8ZhOIbvT1n3rF9FyDQ+UT1iqKaeyN/xGFDri1OqbMnpg20YwIGMOKS0jBWas3s97uzFG6
	 yYDfiq+vdy4pRZLKHZM0ZWERXG0/qP83Fu09KP7KiPyqik+7+vIRlhrE6HSCsNWV5yA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F12B11F01565;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482507;
	bh=XFLAGH4C2iS8ijs2iifFINy4aRCmV1LiYw0JVlRN1Uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=bi07sTjOXisb9WXN8D/ls9Rnw0YjLO0O6V56YLUhOiOgCfPrGOquVC479/3bDCqoO
	 Xc/WNn4nQqNolDLGbf/A6Jdfiawp2ZpvCydmu/ulDhY97jhOeAdBDaZ/eOKp1j9lNf
	 6WsQOMgDkYOvkEADc3F2IgypZDcz5LIpQGQZBVV/vwuSk5z3rBYGMh5PymRdQmy72B
	 AegptzPojVRrbU0mU1NCLwQTnB7cO59gp5Kj4P5kSL9QEt09E/5/ppkSBE2xT+uoou
	 PLV22rtjp+pfytWoONSoNkQqjMb8+Jcmk7mei47W5um4Wct6pO0U7ZAJdG3E6UoYxk
	 2Iy1bIc30EWTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AF3A54A5C;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 2/2] dm-integrity: reject dirty bitmap and skip journal
 replay in inline mode
Date: Thu, 17 Dec 2026 12:41:46 +0800
Message-ID: <20261217044144.492-3-luob87709@gmail.com>
In-Reply-To: <20261217044144.492-1-luob87709@gmail.com>
References: <20261217044144.492-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797482504; l=3282;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=n9gPeOFBR79RXxAdyXMD9NsY/6MXhgv0lC5G8IUpeSg=;
 b=MCgC3zLal8x/uScCpqj/TXnynmh4lYQ7v7un2rnGDD4/8s4rBCzzgD2R6FCaSYoHeOjYDB+wW
 v1vkvLFDGzVD63biSicN8e4IW4RqM6+u0oEOMyz/tfbsvyH560nMLMZ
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
index 9924d42..55f5f9d 100644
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



