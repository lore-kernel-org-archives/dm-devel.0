Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496939;
	b=SCGi5OceUidV+9ZfYN+13EBCr0LBJr82P3WOTYLtHGXOYHBTFgEHgYVxmQfueActGjBW
	 RUfmPTaDQkANA36dfzYl/gSMerYjlSNLYeDdCdE50VrhOsR+tcs9u2nYaNX3v1/yucvMw
	 mNCmQIL9ZG5QE2r8oHK1koVyfWKn0JwdNfZzQysyDobJOc1IRqOnkueDI0fH5jCYfum/T
	 /y6WbMMZRYhPzAPajKFhSormP+xXpQeZZbB/DRx+QJPM552vOxtSzgA/3LcW8zbyc29Vr
	 aaw6zvk2WYlAkSVN9r6HCJPzKCxMCCuHDTiDKMPkmmDTsrbFxxRDheu33ciZt/MHgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kmMzxb2bAeejFvPIcadn9a0l37xsSVjWuK8iAg8XDRc=;
	b=xdi7RqzNufNZs2S7iYFAOhfVKKBGoqumlSaMo1BmYTk7F1iKOVPE+OSIwyczImiFz0LV
	 GJ3oN08fyyo076RoYcyqmELLbfxsGBTbGE7NAMDtB++30+SR3h1hO7SV0nwr3aw7LpLFD
	 4Kum046NzUu8CDJhzZSqZ+FStQCObpxz+iXGEymXnlAIFdNUpdBlzqXGyxmWThINdvhaI
	 arh1dLnBTf8wEChmygs2maBXAXMMpDH5wO6WClQMAiCRa+gcfFjo1dXVwJCUQtioVNfs9
	 MTdeGspjoSBbV4yRcE4DVzvYJJmmvnqn+V2sN+ev3i60pAxJZLdWKoDSFROm2cwcoJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVk1HYx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BFC606A685
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 08:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVk1HYx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC7C1F00936;
	Thu, 17 Dec 2026 08:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496938;
	bh=kmMzxb2bAeejFvPIcadn9a0l37xsSVjWuK8iAg8XDRc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YVk1HYx5FdwF/G3gXspTbGbfRH1L8YPAVtkDA55EHrF4H6pTP9GrxmPeTIwid809L
	 JQfcstAXE+Kzr/7kklq2LdpWLCPNyduJmRHPFoH+Fg5S96CjBkBVGmHlmB4ajSVNd2
	 3wFFxHNGbq3ZPHSrYV7V1r0cSK//UUvExsT0FcIiyfnTgYQxqwCbA7FtHxFyjCzqiB
	 A2CsFDaPZvIZ2ItjN7zN9zyTWH+ZwxyPane8UTE+TwoW8Tmxx+OtyjhD/ABgLMT3u0
	 zLS+O737Dfy0tYD9/uO85O/cxxIAGJ8PGvRVNyvLWQFctHsDrwoxIVl+x7iN1OdEeq
	 xXK+rOEK4FxUw==
Message-ID: <sashiko-outbox-274801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] dm-integrity: reject dirty bitmap and skip
 journal replay in inline mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217082656.470-3-luob87709@gmail.com>
References: <20261217082656.470-1-luob87709@gmail.com>
 <20261217082656.470-3-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:42:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dm-integrity: inaccurate journal_section_sectors value in commit
  message
--

commit bdd660c2710c25994a855a0c533c70e8f00719ea
Author: Bin Luo <luob87709@gmail.com>

dm-integrity: reject dirty bitmap and skip journal replay in inline mode

This commit rejects SB_FLAG_DIRTY_BITMAP for inline mode in
dm_integrity_ctr(), marks it immutable in superblock_changed(), and returns
early from replay_journal() when in inline mode.

> In inline mode ('I'), dm_integrity_ctr() skips create_journal() and leaves
> ic->journal as NULL with ic->journal_sections =3D=3D 0, while
> ic->n_bitmap_blocks is still non-zero and ic->journal_section_sectors is
> JOURNAL_BLOCK_SECTORS.

[Severity: Low]
Is ic->journal_section_sectors actually JOURNAL_BLOCK_SECTORS in inline mod=
e?

In calculate_journal_section_size(), ic->journal_section_sectors is
(ic->journal_section_entries << ic->sb->log2_sectors_per_block) +
JOURNAL_BLOCK_SECTORS.  Only ic->journal_entries becomes 0 when
ic->journal_sections is 0.

Because ic->journal_section_entries does not depend on ic->journal_sections
and is always at least JOURNAL_BLOCK_SECTORS, ic->journal_section_sectors is
at least 2 * JOURNAL_BLOCK_SECTORS (16), never JOURNAL_BLOCK_SECTORS (8).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217082656.470-=
1-luob87709@gmail.com?part=3D2
