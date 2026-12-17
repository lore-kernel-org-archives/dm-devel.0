Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484482;
	b=0CcdyW/Ju6a0ivjy+ds0r6RdU0+lb1oP8fvDMHOvpamzWfSUX0M2xJWFlcPb+tMi64Qx
	 JfFK81QhnN0ro2nC2Dlw4OZRReMJUglwjZ7yBWoqSlZ7LS4UkoSRHH0e2LKToh2gxvVXz
	 o3gdKuIL2KDkR60fUkXY2lHkdfa3ADqc0VbIaA4MQl4c0rDR3h/mKKhnev10wwI6Oe8/H
	 obOxjeNyP3DwQhp/mk4XnqiYZWQoznhG0P6ZNNS4RTDYagI/5/Gx7zIatjVMtLoO325pr
	 xGlKy8ZK0LCSeeZ1QLehLxOoeIYy3rtg9fB3WP2PZpTOAWNfiwSgOej/nFJjlFqLI8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484482;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RicnqFosK0+Izltf/oRDa9NfcFcWbRMyUE3B5DyE5bY=;
	b=3G+a/kNAiBVC0WwhIhbQtV5APoBu81943fFOF0+zTrMH0mcr83NxfEa1XB943MXPiNaA
	 WS5W7P8ULShDQrkg7w25hrXuCEZ2XTNnPp9EhP2AQTmjFCzykmr1cVzs/0ZgFUp+73ERt
	 JFe63gh9V11UkuYLRfbbUOxR8Uer6mR+CETZT2hDqGafSmIPiMsLySLGXaBgGfuyZh9Zj
	 zDMFE/687Pf/uyMoVVbkkPi+4HNXw2dP4zOG1/JaqY/NYgvDJow91jEQliUYSJX6mizTN
	 g/kFn4gbiydgkz8GVfaPqYChKDLzfP575wySf5JChdF565UxR6C6quxcyDF0GmMYVsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXZLswT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3C9606A31D;
	Thu, 17 Dec 2026 05:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXZLswT0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484481;
	b=c33nLC67TwWSdgp1tUG+L5oIOinzmH15sBEvVUB4zsX+ERMvmiISinay9EMazq/8Voxe
	 i4soA6gY5PcphhwoB2GnAnzYiQIpDUQzuN6U9ckVfPkXpxsbBXp8P4VJZVxyD7/qVT58S
	 GCKSzIkjsH3pHS3RuTTolvq/hg44GYQW3xjc+qJualULKzFO0rTvCqaXF/GNa3F1kjSAR
	 mF/Wxzz5agO3cGynllyTfHnVEsh3sKwYiwZxyYGNCZ7T64ffOMcsknPXUPcPyUaIC0Lhx
	 7o2zpGX2geKPXHn87hpkAByy5Irk0jLZydBRGVRNmOERhs/xRTpnK4fFIGQRShsFTtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484481;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RicnqFosK0+Izltf/oRDa9NfcFcWbRMyUE3B5DyE5bY=;
	b=Yw/AEObFIc+7r99DNX9xhG/4y/ZSTCKh2NdoaiusuVqNlL3zWB7LNKArwaP7d+KVlyke
	 EfCDlyiNDgfg4zdRGh+m1dSWuAMr40K8FpzgoiH/629d66Rfv2qt1cArTS8htjPUemX+T
	 1qMM3azmL97aWoFyABAB9m3AsyJd01lgZ3Wn3TDOXSYg7hufChzLI5qhmUFB8RuAa31Mj
	 dlqnFpwyRRVa1V10MZsgrK3BMJZN7sRFbFYOA8uoJzossQtjDbxScXcyhx/ddNIC6fzip
	 nLKOj0Xwzpks1CAw5pBB72zujiozym7Kl2mRHY7i7FOpgLUsH8ORAap94nz8I07rE/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C1B41F00936;
	Thu, 17 Dec 2026 05:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484481;
	bh=RicnqFosK0+Izltf/oRDa9NfcFcWbRMyUE3B5DyE5bY=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=XXZLswT0jDh7rzb9n71yAUVYnr3RBTpg94vSkKnw6QrPaFfDA2AennMMQsLp61q35
	 hTs/qIw25P+/sQi6/chIHqanuAgdJClFdaUowsDgDj3BUWdIYU/ENkGtKcRjwoFPGC
	 aKXMTSiuscbl5zYIe+7HI34A1ExFenXNIij9deBx0Sdh4FVDRSnQI4fF3lCHlC/03/
	 lm0QvLPhHsgXpNxtRsotUba5paj9b2FsJ8QWYvbZAnrnt920rk5Lwqv1vx+QJLB0qV
	 wnQybRNAloi0qeQd/v9WWOUVL2fc0M1l0rPCPUPHo1cI0oEpcdqncnWi+ejnHwxgQ3
	 eMKw+OYR55YUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B141C54A76;
	Thu, 17 Dec 2026 05:14:40 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v2 0/2] dm-integrity: fix superblock validation crashes on
 ctr and resume
Date: Thu, 17 Dec 2026 13:14:39 +0800
Message-ID: <20261217051439.478-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797484479; l=1899;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=+dwFO3ylG5wK8KrtDGl69e+Pa9FopabCZdPFsEAKiig=;
 b=bXhnX4IDCJG+jY/Zx0W+78C+nV22t2A4PNsO1st7R1Hmz+L/Rp3/BbCBPaLReXjNIGUUjsvzG
 9qBE1LvAbwhCCLggjbwdKwsFvWN/ljlktGlbtoPL888XA8PwWN1Fciq
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes two superblock validation crashes in dm-integrity that
can be triggered by a corrupted or modified on-disk superblock during
target construction or resume:

1. Unaligned sb->recalc_sector when SB_FLAG_RECALCULATING is set (or about
   to be set via saved flags / the "recalculate" option) with
   block_size > 512 triggers deterministic BUG() crashes in
   add_new_range() (via integrity_recalc() / integrity_recalc_inline())
   and in block_bitmap_op() (directly in dm_integrity_resume() in bitmap
   mode).
2. Inline mode ('I') leaves ic->journal as NULL, yet fails to reject
   SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() and superblock_changed(),
   triggering a NULL pointer dereference in rw_journal_sectors() on
   resume; replay_journal() also omits an early return for inline mode.

Changes in v2:
- Patch 1/2: Address Sashiko AI review by checking (ic->sb->flags | flags)
  in dm_integrity_resume() so saved SB_FLAG_RECALCULATING cannot bypass the
  alignment check when the on-disk superblock has SB_FLAG_RECALCULATING
  clear with an unaligned recalc_sector, and move the dm_integrity_ctr()
  check ahead of ic->recalculate_flag handling so unaligned on-disk
  recalc_sector is also rejected immediately at constructor time when
  "recalculate" is requested.
- Patch 2/2: Unchanged.

Both bugs were reproduced on unmodified v7.4-rc4 KVM (loopback and virtual
NVMe with 64-byte inline metadata) and verified fixed with W=1 builds and
full functional + negative regression tests (including the v2 saved-flags
and recalculate-option bypass cases).

Bin Luo (2):
  dm-integrity: validate recalc_sector alignment in superblock
  dm-integrity: reject dirty bitmap and skip journal replay in inline
    mode

 drivers/md/dm-integrity.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

-- 
2.43.0



