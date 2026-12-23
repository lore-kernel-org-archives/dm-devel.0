Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059171;
	b=yCHOGQPllSWtv5LTcm8S2+1IKmDaiR8B143Sb+51xyg7gHr2rZGFt/ljnUni7qh+Fxe/
	 21c92ZRFwnxUNxbc/plNZa08u6JdakkSoV3rKp/dJypKCumovWwA8wluBzLlqNEwxanj6
	 CuGaHZsiSaXhdhTfHm4yASf9k1zkWGHyVled8q+c/6ABBM/NTyrBV4vpcwntJv7uYsxI3
	 ysap5kCAJw5v3xadFDj3r8co0acvcG2NLgMXHDtn5z02yFPrCUSfxpuCH9kLXeb0TsZ/C
	 q1zZjG2A5TGy/Yaf/MvklkEeECnQ9Eyoh4LRDdOg7Si6mbZGktXVrkj9LkAyOAPUFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4wWi+MzIoAPUJdy/+qxWciu9y38dw/Bd/bglHksI8KQ=;
	b=MLzMjyiJs07tdAgpenTb1QWQgTQawjmHbUeaeU/P5CMO9jOaUpdIUq5CM0ADzKLQ0lP/
	 ua1QH7tabE72FinNrQ72rkbiwICNaQGfv02QNpL1519b92YtQrXcJr2aBWEJoYHEmiakm
	 mlbz0FejzMyFe/GbLKztyaLQ9UMqZMf1SpW1HxidnWi7N94Dr2zy8BAYnXzVrZ8J8/oF2
	 yUh474vRV9/xTfvGbqU8bR4hzjhnaEobJJ9roL8U5GqHN1vAbzm3vlw9kkHhviFe++95J
	 vtnoIGsP7HrBuK0bmt+UKsY20tjonxtH1uECpu8qcAmlL1q0jyFtgl809mysQMHsd6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjmwpnCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420D9606A31F;
	Wed, 23 Dec 2026 20:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjmwpnCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ECF21F000DA;
	Wed, 23 Dec 2026 20:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059170;
	bh=4wWi+MzIoAPUJdy/+qxWciu9y38dw/Bd/bglHksI8KQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TjmwpnCdqjy1fSvE8txAMAMbsXwhopo3PKY+NNvR55j1yMZ+K3e+Rsd/YFLB6pTbL
	 9RffroZHXtYdq7FJ6Qf4vnFV34g7mDUPUCozsM4exqtD3RS0XvcUD31ZzK4a99ImUZ
	 mvRVq9IbcaVSmsmIP0wHSw39+5saITQisWUqwCG2OnNLG6gp5oaEmu+2rX9tRYBUSP
	 NltLWCVmNmiNIP9OpQnjclr3bLV9CLIza69jMGZM4VjcmQCShNt23I5sOYDpMwVQGF
	 PgereEkCdzeziPAWR+A8OXFXnEJZFH9Kik2mdDeubm1UTmUQIs+Kb1MrVRZy7T4rf8
	 JhmFXqwOTdkQA==
Date: Wed, 23 Dec 2026 12:52:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
Message-ID: <20261223205249.GH6642@quark>
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798010647.git.laveeshb@laveeshbansal.com>

On Wed, Dec 23, 2026 at 09:28:33AM -0800, Laveesh Bansal wrote:
> The block ciphers under CRYPTO_USER_API_ENABLE_OBSOLETE have no user in
> the kernel. This patch series removes Anubis, Khazad, SEED, TEA, XTEA
> and XETA. As there will be no obsolete ciphers left, the last patch in
> this series removes the option itself.
> 
> I found no program that uses them. dm-crypt accepts any cipher the kernel
> has so volumes using them are possible.
> 
> I found one report from 2023 of an Anubis volume. Details are in the
> notes of patch 1.
> 
> Debian, Ubuntu, Fedora, RHEL, SUSE, Arch, Alpine, CachyOS, Chimera and
> Gentoo's distribution kernel turn the option off. Azure Linux, Photon
> and Manjaro do not build the ciphers.
> 
> Oracle's UEK, NixOS, Void, Deepin and Armbian do build them.
> 
> I built each patch with allmodconfig on arm64 and x86_64. I booted both
> architectures before and after the series with KASAN, lockdep and the
> crypto self-tests. I did not see any reports. Afterwards AF_ALG (with
> af_alg_restrict=0) and dm-crypt no longer find the removed ciphers.
> 
> I used an LLM for research, the initial code, tests and reviews.
> 
> Laveesh Bansal (5):
>   crypto: anubis - Remove the Anubis cipher
>   crypto: khazad - Remove the Khazad cipher
>   crypto: seed - Remove the SEED cipher
>   crypto: tea - Remove the TEA, XTEA and XETA ciphers
>   crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE

Thanks.  This seems to have been sent out against cryptodev/master.  We
are in the merge window now, so it will need to be rebased against
mainline and resent.  No hurry, since it cannot be applied until after
v7.5-rc1 anyway.

Commit 1 mentions that the cipher was marked as obsolete since September
2020, but the other commits don't mention that even though it applies to
them too.  I think it would be worth mentioning in all of them.

Some of these ciphers also have an insufficient block size and/or key
size, which might be worth mentioning too (though, sufficient sizes are
not by themselves a sufficient reason to keep a cipher).

Anyway, besides those nits this looks good unless the dm-crypt or
cryptsetup folks have concerns.

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

Interestingly, I found an use of XTEA in fs/fuse/file.c, but it uses a
local implementation so it is unaffected by this series.  (No surprise
there -- there are many examples of people avoiding the crypto API due
to it being unreliable and difficult to use.)  That code is outdated of
course, and it probably should be replaced with SipHash.

- Eric
