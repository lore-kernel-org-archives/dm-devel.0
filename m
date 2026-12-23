Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061279;
	b=ih7ALH9TSLY+kqucTLLdT8bM928q2bXFN+IXSgDf6BbaIJWJA8560mmasGh34PAl0hqL
	 DOmeK5GrD5HpQWeL5O/EiPrE/ShK7qm2/5qcBReIU5dq+8kew8JG+teDg5DvRqh9yxHui
	 MKM0M9A5UTTY2yJ8I+d6yyPV9lWE50bW+vuR0Vfwgj14gtx96FUOVpGyWwjzvYxdiGMJ1
	 Fk8dRyjfqMWKVHzHYUF1ubPuhxx8BeDnh+mbXT5pfIk3cIsZMbfO6sROHz7wB9bECx3Yz
	 U9Sk9f0SiR8THDJ9UYRRbHTK0/fwc9k7THxga9R/2T0Sw+ngQir8Gl6Ei2TXSsqq2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kzl1tDSaZQvf4awqIEWe0tWwNZYMfZyy7jHk7nap5Cw=;
	b=uu+3+eshleUSR0HQE13DQKqt311ySZmH39DhilRMt/qmlzCZqJYjj2sHDcsV3E3oTpFt
	 NsKSQgSLd8PweoOT9URwW2yegF9UljzLJ8Ec9Ss7ebfOfY7AfprORT5RRFw8DcnjuvuzD
	 X3piSj9BeFIGDTLLC//48UiYMtLz2lJHYiAi5ieFVyACX4YdricjnjGhGQaLx26HDViur
	 IYeDkXZCXh0fc8Zs/Twg54nwaHqe+Zh24rLZ9xPtmLuOFLhEeCSPRdal8tNqkwLCG/+Lx
	 OBGQ8b8MIomBfqnXMOOnAwAyFNOvr5aHdhBA6dDG7C+vdrfRjp7FBs14gr5tZF/VpbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPsN6t+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E8606A31A;
	Wed, 23 Dec 2026 21:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPsN6t+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1661F000D9;
	Wed, 23 Dec 2026 21:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061278;
	bh=Kzl1tDSaZQvf4awqIEWe0tWwNZYMfZyy7jHk7nap5Cw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GPsN6t+FKAy1j11pb9ItDKlnUscO5UxAN5O8EcycM2U93YHS5UwC+2W7z8BGCT/4S
	 dkR2aB0L6q9nMuCxW4k4gq3QURwkJKxXCAM4ImeOT1B6mgg0W6BzRjeYysq3Lj9NwJ
	 0oTEG2iEjzWiiTCUvlwqrNBNJ8Vlms5sEJgrVqxBUK1uw+xM7SxZSOiWT8PsQFh8Ui
	 /B258dYSkwiXTDGWInncYgs0l40R6IxNo5SInLbyI3Rx3yuBM9pEHZJHNNt166dyRx
	 kozqjO4gNntcAIxBPX7U2nJTWQXrJ+Asv9T8yPOl/vkh277jFgBoolwxBR2jZ3u8e6
	 +4ReS/NwVii5A==
Date: Wed, 23 Dec 2026 13:27:57 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>, dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
Message-ID: <20261223212757.GK6642@quark>
References: <20261223205249.GH6642@quark>
 <20261223211008.71032-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261223211008.71032-1-laveeshb@laveeshbansal.com>

On Wed, Dec 23, 2026 at 01:10:08PM -0800, Laveesh Bansal wrote:
> > Interestingly, I found an use of XTEA in fs/fuse/file.c, but it uses a
> > local implementation so it is unaffected by this series.  (No surprise
> > there -- there are many examples of people avoiding the crypto API due
> > to it being unreliable and difficult to use.)  That code is outdated of
> > course, and it probably should be replaced with SipHash.
> 
> I will look into it as a separate patch.

The odd thing about that case is that it seems to actually want a 64-bit
bijection, which lib/crypto/ doesn't offer a modern primitive for since
it's quite a rare use case that modern primitives generally don't
support at all.  It might be okay to switch to the SipHash PRF and
accept the collision risk, similar to %p pointer hashing.  If not, I
think the main alternative would be a PRP built on top of SipHash using
a Feistel network (but that might not be worth the churn over simply
leaving the local XTEA code).

- Eric
