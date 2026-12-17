Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482507;
	b=pNikx7gfoaJiovz11wpAEygN2SBsNOD6kcHPitS9iSf7X/ChRYHawJ7tJNG8qeBSj2fT
	 P2hh5qOvpgzbYyVz5uKGUUqPaUUhLFMkcerwUx7x4K7HsthPewdgOa++L61wd54LRDJ6w
	 x0YVM52itl1H8MrngQWpvZxmjijMXCLvU0co26OB04qJM0ocs0acDYDYbmqxGe4MXHdrq
	 mMCDfQXFGVj4PYUqGya6m3AOqzUsfdN14UJkSNnzG3IriOmvRyn7lPxjMVEXoKpzVXzIv
	 KKsA4soVDRfNM8fvSlt87YkynoUm18oqOVtC63VLDl8dDzuvdsIZ7gYOcWbGmRg2CXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482507;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x0Pzzw1YMP9c9PWYEOgNbaFko5C1yzFHWhc7JiHKSQA=;
	b=tBcTo9twkfSyB9gD1yCsPpdVmu6TUoxdlfKTBj7QjqxAM8nBppMaRT3JGXIagFyg6bBJ
	 t2gfKHeIoRc0e8uHrVHRKus2BQJrh7Icr53IjvxX4WNpRZfW445AYd/1D7a+nio1v6sb6
	 50CV4WGqX/XsSpsDM3yRU9fgDXSTRi3ZBNMsnBs6k88NvN7HoUP+OUvALQM0UuScG9REK
	 X8aad78ksTKEv24gDOMUCggbsnYefvXgTaVqIYxV48VO5jrsQ2TylxOZPKYPvWfh9MORl
	 dU+LiqQcSLNqyhOugw9/taZKE6a5q3DbQ4zE8QNKP0O/hbRB4Lv8dF+fXyIqLHLELjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHCdLL2P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949AC606A320;
	Thu, 17 Dec 2026 04:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHCdLL2P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797482507;
	b=a+5kIm4qzVCokOTuplRcts1ToWtd+lAaPYI+FoqwdKru88pGEE00WxRaDURmvDQSPx8D
	 lxWgzlywzWE1WeJpdH2ipHBVwb60uG1ddadExBs/NiEXVLQ5pE58eL/QD34jjhZZ0V81I
	 gUUhdjqRLog+Qg6c+VRJM/Q04x/sP+dxio20y1FHYDQH9RAPEGbi2b6I4BgcDmsvVHWZ0
	 3f0LZCMsmLoG5xggpJLJ/0Fq9wA5MrgzEe3F8RuVsPrchLhIdvoBy6AJwmDefN9VfarJB
	 SSFZmMosdbnNp/6C6YzYGcyzooKm8x71/0/PkmnBhVFxhdHtA0muMX1LWkRa6c4/6Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797482507;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=x0Pzzw1YMP9c9PWYEOgNbaFko5C1yzFHWhc7JiHKSQA=;
	b=21gCfMTk9Qvgj8amciodI8bQkhCrHKKcU4HlKIMgahKuYMeZCXT8b2Ougw3YlUCk15k2
	 dgesXHDxu2dfwoukc+Kk1uzWoF0d0pvBOW/J/GLf9QG+KjOWLSFFZfo1J7wLaOc4LOCFe
	 8E87D/gyXze6CpkdA3m+o6MvHuO/iA3H+DyBjGlFBVSoUbv+qNwM79q1Zt2pkYUVE5G4H
	 IpD2oEWTRa/MIu3ldIN9jImKMp/jqawe/k4cSuUG1ic4sKLaMI8l+W8OP6RtXob63Ac9u
	 BttRM44wtSB8dSFrxkqgIcjyLn7IV+Dats/t8Zb0s+jEyMaDFXjbxT211yF3aqtkrjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ABCE81F00936;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482507;
	bh=x0Pzzw1YMP9c9PWYEOgNbaFko5C1yzFHWhc7JiHKSQA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=BHCdLL2PCh4hzLdtD0LAkBzWOG4RwxN5vbWfb9HMRoQ4tOfCwSPB10Kmaf9N2YIEC
	 G5ZY6w/k4Q7BjWil9l4IZLP/q93n92/5t01ts6gtthCo+8QzUt/jZAP2h03qde2Gkh
	 WM+EqBCVFxsFigf6Ed9ChHZ94EHKp75Z48Pab/zgh3B+6M9zKFWOoSGDmrRyjhU0jz
	 I1mUqJ0xHFFv7gOGQwCvBQb3jzdNs1GaG/wZX0TFTOetnhUyvvye++z+D0wOGMOC8F
	 bEQOXdV7MQ4hRJVAXOiRfW/b2pEl0u4WkyZEexd1bmYkMW99DkYBV6WyZYVSbspnzM
	 BEE9I0/GGShnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09F4554A54;
	Thu, 17 Dec 2026 04:41:46 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 0/2] dm-integrity: fix superblock validation crashes on ctr
 and resume
Date: Thu, 17 Dec 2026 12:41:44 +0800
Message-ID: <20261217044144.492-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797482504; l=1249;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=fbX05bX9cLznbUbEpaQQtmcljEz0rJqvYjssCsfrHTI=;
 b=AW9Cmco9SML1Aw6JD+K3CV7v8bkSaRk0pOjDPUveBIqvag5Zgd+tq5rnmw9BuddjEz0xDit/R
 vpOdq2/nmg0DImhhDxfwV4GSnvF80L62UMC99Is666tozMPDbSbfk5L
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes two superblock validation crashes in dm-integrity that
can be triggered by a corrupted or modified on-disk superblock during
target construction or resume:

1. Unaligned sb->recalc_sector when SB_FLAG_RECALCULATING is set with
   block_size > 512 triggers deterministic BUG() crashes in
   add_new_range() (via integrity_recalc() / integrity_recalc_inline())
   and in block_bitmap_op() (directly in dm_integrity_resume() in bitmap
   mode).
2. Inline mode ('I') leaves ic->journal as NULL, yet fails to reject
   SB_FLAG_DIRTY_BITMAP in dm_integrity_ctr() and superblock_changed(),
   triggering a NULL pointer dereference in rw_journal_sectors() on
   resume; replay_journal() also omits an early return for inline mode.

Both bugs were reproduced on unmodified v7.4-rc4 KVM (loopback and virtual
NVMe with 64-byte inline metadata) and verified fixed with W=1 builds and
full functional + negative regression tests.

Bin Luo (2):
  dm-integrity: validate recalc_sector alignment in superblock
  dm-integrity: reject dirty bitmap and skip journal replay in inline
    mode

 drivers/md/dm-integrity.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

-- 
2.43.0



