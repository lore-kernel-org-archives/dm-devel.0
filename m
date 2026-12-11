Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992759;
	b=HlCBSy0/k+5MtVrge0y0x17HbUQO9JhVsGE3MQms5pHidGqUOA93evuFN/POlATKdfcj
	 vQAcuYpP996+ncIBdOkttLZuw0FBzBzOp0Lu+qr6RHDVbs1cgo4iXi7vvS+DPlX8l1i4d
	 tcH0L4rtehIGA5YOOx0Lc9gdaWw0g+W5zf/N6zqo7LM0h0Mq6CQR5Z3iiRDRp181v5eM9
	 E3AeoiKfeW82Fqm6/JWfXR3iV6Tckp08q+stIMuuLi/BZKxsYAn2BGxR6xORp9xirKEI5
	 vnAYd6pVMpYnlDovtClurq1ZW08gEyVkiFbgsLwlSNyUT9VWYoMghO4DIUakgzND0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rlvZRR1/m6xb0wk+QaQsAwONeDZ2VngVNN71dvokTM0=;
	b=BHloQerpNWVS6wjuleHDybA9GmoMx0op5oXD5TeI8VzINnDSpZ/93TEi7ggnvmOQ0kCm
	 KXyJslLNhp+lwo2flFQp8ifZ9KatLTpNI4J4BMpQWbDOC1ZVUr9lqoy+mkjtZ90MBR6x5
	 ckiFV+V3o4bulQ5DDuNdsYrNvFvyHrIKTf6PT8VEBzRWVGdSYkrpCKySdGpK9gj8nizO0
	 nxnaDtv6B0Stois79lahtcf2cWhdONmHc4jEFjaLj2r1S58oonVQQ+QnGscFCvVz9F976
	 3hFCFzEgGrWbxJpi5MT9zxb0OUET5MEQ2wZJUKHZbSwOapKOU+EIdMrBZOJcrzWKkOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ensz8cpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B5CA6606A68F;
	Fri, 11 Dec 2026 12:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ensz8cpV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A5C951F0092B;
	Fri, 11 Dec 2026 12:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992759;
	bh=rlvZRR1/m6xb0wk+QaQsAwONeDZ2VngVNN71dvokTM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ensz8cpVgwPtMKYQPkFm+CVFPPWNdUUN7izuSqK9EqdiGLihi4d6mXgn/5awmObtc
	 ouaWTipIUqbDpcGYyaeuLRM1gLp7weamE7RztzSS7H3tMPGTxBFjJSKpLzp6WbTxKu
	 j1jCsDel6UgIe9TIWLpai8b6EGklk2QXBlroHMn1L7eJ4BmreZRZWSVn16+0H6qisx
	 hI+NzZtiXbB9mhtFapmL4cdDBg3tjW5ZnB6F1QCp1/Wl1ardDlk9V21XOSIMgZkXi/
	 mINpeLUrbwzf+lQv/GuHaXsvRD3ek0cuRo2KSfz/uV6zVKKPGNMM+ZiRl448oGN0oZ
	 72b78SjGah+4g==
Date: Fri, 11 Dec 2026 14:39:15 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: keyrings@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/17] KEYS: trusted: asymmetric keys
Message-ID: <axvu89b5rm1XtxWv@kernel.org>
References: <20261127055602.2357884-1-jarkko@kernel.org>
 <axs6QXVIPI0ufxoC@kernel.org>
 <20261211023912.GB2514083@google.com>
 <axvgg1S6iTzrrlCZ@kernel.org>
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
In-Reply-To: <axvgg1S6iTzrrlCZ@kernel.org>

On Fri, Dec 11, 2026 at 01:37:43PM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 11, 2026 at 02:39:12AM +0000, Eric Biggers wrote:
> > On Fri, Dec 11, 2026 at 01:48:17AM +0200, Jarkko Sakkinen wrote:
> > > Eric, I can send the PKEY patch separately, if you want.
> > 
> > Yes, please do.  Enabling features like kernel module signing should not
> > bring in the unrelated KEYCTL_PKEY* UAPIs by default.
> 
> Ok, thanks, will do (eventually).

I'll add also a note of subsystem interleave.

I mean it's weird that router (own one myself of that brand, great
stuff) patches go through Herbert in the first place. Probably both
subsystems are happier without having this tie.

Br, Jarkko
