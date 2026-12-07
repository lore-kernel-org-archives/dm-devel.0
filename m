Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677841;
	b=sStE8+cUPHYRw+txLtsuJ/rLae84Zum/W4oxbypDOKlUfgiBUnepxLchO6u980FyaW25
	 4ZO8v8CuF3OxN2YsGwx3btWmv5qG3DYNDwMX5+Gw9d+ytN/yOk7Sf6rQ0TvyO95CbdAvB
	 fkk40KN4dJnXn8L6huNk7wBGhdnvxvnxxH71ihKwLgjKiA2f4h3bk1KrETlREbMik+kmB
	 Yk4YcoLqfarChUgb35xcrbgCkjadCgMKeul+KAuh4OrZSuKs0fDF/alXVk5cP38YI391N
	 Nj0DAgnv2JsNTWZxNn+OyzglcUNze2ZxspBFYs8Oo8yC08fdcXVocaaujexuF5cztAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fe5Q9H10oZpYYU/dcIpB3h+tm79lLoM56fPn9fF4RB8=;
	b=I+Z3lnrtTsz2hK1BgjfrmR/vD4PD093Ddice6iwMSMi9SmlNo4y/SND2aFBntjZMH8bH
	 GzDpo9OHK13gg7rs7eM9tqm8dasLw6JVsjfFQ4FQPeatrnfDDYhwAu7gq/8zW6bLUhsSK
	 5byyBsyIvKQiGCfLCwG20RFJZLIiGJCmpLrBDK6LFvifrVXVwJKV/O/hbq0E6Y9GvNAtc
	 QsBBVg9KVfT/lT6cVMh6ipxLoQOXdevuSSHjmzsbj4yAZ/ljrBfZHy0Mw0+emIriAtuaW
	 ZN9tze7n5uJqEIxXBrPoZwjG207bvxhO3fOSxKCQo672BjNrX4Anvx/CUCpLEOosV1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fu7w5fRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3BD606A31C;
	Mon,  7 Dec 2026 21:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fu7w5fRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF481F00936;
	Mon,  7 Dec 2026 21:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677841;
	bh=fe5Q9H10oZpYYU/dcIpB3h+tm79lLoM56fPn9fF4RB8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fu7w5fRpwvti8mE4uBuPbAA40JjbnFsncjxLQDGoxvVLB76Jyf3wZgdl4rniadxl2
	 VKzDGZkDstQxxBZntnkvWRuOgSC1dVI4MvpEorgcEn3OzVbqbA41tVPzZHKWnzVbku
	 isEVPt+9KKaCc7wfbTetAp567PhzrNTw0D3X88RK37klkThHpZQj33YDgRkoJlnr+H
	 KUaH5vlhNPBWVlPrZm0I6UC4whQpmhv/FNvfR4RfGXZODKLB6enF0jewPutFy5qDCR
	 mbc3htErqXpFLycHu9mrQmgEygHcrx4XIwJ/Dq+t1YTg+6bjEj91mmY8g+9swwV4E4
	 uKsA/PptscrWA==
Date: Mon, 7 Dec 2026 21:10:39 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Jake Joyner <jake@jakejoyner.com>
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dm-verity: simplify hash level size computation
Message-ID: <20261207211039.GD1010416@google.com>
References: <20261207024157.75198-1-jake@jakejoyner.com>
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
In-Reply-To: <20261207024157.75198-1-jake@jakejoyner.com>

On Sun, Dec 06, 2026 at 06:41:57PM -0800, Jake Joyner wrote:
> Use verity_position_at_level() to compute the number of hash blocks at
> each level. It shifts in two steps that each stay below 64, so the
> special case for a shift of 64 or more is not needed.
> 
> No functional change.
> 
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Jake Joyner <jake@jakejoyner.com>
> ---
> On top of linux-dm for-next, which has 2ec86312a1c0 ("dm-verity: fix
> shift-out-of-bounds and overflow in hash level sizes"). Tested there in
> QEMU: the syzbot reproducer is clean, tables with 2^64 - 1 and
> 2^64 - 616 data blocks are rejected, a small table loads.
> 
> An AI assistant (Claude) applied Eric's suggested line, tested it and
> drafted this description; I reviewed all of it.

Reviewed-by: Eric Biggers <ebiggers@kernel.org>

- Eric
