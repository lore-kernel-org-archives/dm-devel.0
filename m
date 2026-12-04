Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422787;
	b=kgyitUHlpyoApSs+biOtv641gRWqS/lXY/8u+li13sRKA2QhrSByIsTiJ4BpmhcpnvYy
	 xxWm9Cdrz5yz5Dw2SFna2nMNiY/52x/GEW5EnVTnRf0fkH1oQJjjNZukjan/J4DnLF0a/
	 F8czljb+P8fMmlBGYdKwz/l7FKBs+6g7AEuWrH4MfOkXN/fZgPd16M8Lygu2PJJPqDIQ3
	 7bek+C1kIhn9Ifn1Mpg2mMKSBLAlgebPnAefveZ897zjNvuBbZb4JyyNqNRmO4AzNhdh6
	 kPqFJ1SijF7yhLktSgzh389HI84ADSMD7DW1N2ulahSiRpdwiFO6vu9h2q+imeQ0PTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jDx7XW4UEG9QhLadoXZ1GPYgBp1SFg7wKiEXnkCnlbs=;
	b=nfV680mq4h4ZO5IxMJ1uGt5WHYKgCsbvY0IlwHcVW1GteCVJ2Gm2cW4Ks1Qq77e5Lkhh
	 qPpIORN0l19fw2LF7cXoNFRZVhOTGNkiv1pECGF01rh+bmne36cdEnXkfOhzx6vusPLEI
	 JECGunWgs/4SqACpSEwDyJhf8OK8aCF8gDFKRVWambnugRM2ofJQ4QuK8Qs15vKuBAW1g
	 NHNLDTJ5sKzq4QmDbRcguQzMwSaYTybXdTKZXqrmxINjmSQnCv4DTCY/MDqBzT/n2iHn3
	 R50RlRcuT1hLh10Bb8t7cM8vxapLwi0nbyS1kdv/rTP2Hc3SIk6vAlYEMYqLaQUvvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEeD+sYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B2DF2606A322;
	Fri,  4 Dec 2026 22:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEeD+sYB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8A7E51F00936;
	Fri,  4 Dec 2026 22:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422787;
	bh=jDx7XW4UEG9QhLadoXZ1GPYgBp1SFg7wKiEXnkCnlbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MEeD+sYBYFaBmSFl/X60K9A29EN45fwz/XkWIhZk/eGx+9JsGfb4plWANpP0pEEFs
	 q5CWbaCjnKhkQ5bgJDr0xpZA9JKh/Kj2oBgqx4CRwu+FYrJHDs8fvy5Ob4HWi2Q/c0
	 YyuFz3iJPLqboRPAsHnzDk5Fpu9o70D9T/bK22r9DqpTWhz+u9AvYAyFRl3nsXG6cE
	 YY75hLwTSKLT80BdwP/MJzB3WIpreKltiGRO5S3De5CsmcpBXPFlrG3BJRFd1qVJCw
	 hZOsvYVJMV9hkw9TbAvOTeryUR7AtP0/8fS6ykO5PkklydmAv0nm90i1bS8fLZLGjE
	 s5JiNW+tmw6QQ==
Date: Sat, 5 Dec 2026 00:19:43 +0200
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
Subject: Re: [PATCH v6 00/18] KEYS: trusted: asymmetric keys
Message-ID: <axM8fxalR7EhAnMC@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <20261129232320.GC2118@sol>
 <axM7v0CW4PfgcrJB@kernel.org>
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
In-Reply-To: <axM7v0CW4PfgcrJB@kernel.org>

On Sat, Dec 05, 2026 at 12:16:36AM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 03:23:20PM -0800, Eric Biggers wrote:
> > On Sat, Nov 28, 2026 at 11:56:02PM +0200, Jarkko Sakkinen wrote:
> > > OVERVIEW
> > > ========
> > > 
> > > Extend TPM 2.0 trusted keys to load ASN.1 TPMKey [1] asymmetric keys
> > > (OID_TPMLoadableKey, 2.23.133.10.1.3) for RSA (2048/3072/4096) and ECC
> > > (NIST P-256/P-384/P-521), and expose keyctl pkey-operations directly on
> > > key_type_trusted. In addition, extend TPMKey support to derive a
> > > transient TCG H-2 NIST P-256 primary key on the fly for 0x40 permanent
> > > hierarchy handles (such as TPM2_RH_OWNER).
> > > 
> > > This allows provisioning an asymmetric key whose private portion stays
> > > sealed to the TPM rather than sitting in plaintext on disk or in kernel
> > > memory, while letting privileged setup load the blob into a keyring and
> > > grant signing or decryption access via KEYCTL_PKEY_* without exposing
> > > /dev/tpm0, /dev/tpmrm0, or a userspace PKCS#11 stack. For example, a
> > > UEFI Secure Boot Machine Owner Key (MOK) used for local module signing
> > > can have its X.509 certificate enrolled into MokList while its private
> > > key is wrapped into an OID_TPMLoadableKey blob and shredded from disk;
> > > network daemons such as iwd can similarly authenticate with TPM-bound
> > > client keys.
> > 
> > Though patch 2 is nice, the feature patches 8-18 seem to add a lot of
> > unprivileged attack surface.  Unprivileged processes will be able to do
> > add_key("trusted", ...), then KEYCTL_PKEY_* to do expensive TPM
> > operations or attack the new ASN.1 and TPMT_PUBLIC parsers.
> 
> It's good to have this code and this was my annual update. I agree
> with you on that it could be that there is not enough weight.
> 
> However, "KEYS: trusted: Allow ASN.1 TPM2 sealed data shorter than
> MIN_KEY_SIZE" is something that makes using and writing tools more
> difficult and is not such big deal to begin with.
> 
> Also, one thing that I would like to put in place, and which I've
> successfully implemented at least in Rust (I've made widely used
> Rust TPM2 protocol stack in the past), is to extend TPMKey loading
> to interpret TPM Command blob part.
> 
> So what I'm suggesting is that maybe I'll do that and cherry
> pick those non-asymmetric related patches to that?
> 
> It would be nice to be able to anchor keys in a robust manne.

With this code I wanted to make an "annual update" because even
nack'd it is good to have it available. If it was needed, this
is probably how it should be done. This is all mature code.

Br, Jarkko
