Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956062;
	b=Kne55SYvtF9gFIH/HbsVqrpVo96du4r9ENYgEBiT3v8uRwinDQZwHxZ5LpdM6yoPhEck
	 du1YA3DNIIonWC5/6Yl878oCaj/yNk77lRb5rDYA/m0lAsDinJap4XcSFIb9nW6azdmqd
	 UOTXjU7eN9MiK4xIDPNqHiDefhL6irb8sSAfHhESOOt2CGG8TE+mubFlz3TnBHccr+4e7
	 l7Q5Nr095gsyX8XR03sEnwQTHESxSBB0gJtdn9MCsYvbL5lYyJzDCZGFOshNLCSfStIxg
	 ROx77IrnZT1NVjY+TjEJ2lv+AangIbk0s0gG6XNRQZZIW/E69wLQhLfLdpB4axHZ13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cI2OoVrcd9uPUMrapeeL2g7pOqQiuDqmSF/l1UNbdIk=;
	b=BcLlN2M+ewHh9HKnW2r7ZMMz0v4F4ZjLWW2u1gMvXF2iIE678/ER6lBFY5mkJXxxIHez
	 56vAII+18kaOTre/xJW14yo2IjK8cinIVhVS1vSJ1LcT6tYfHKVPEPyNK4TY0HH3th4HM
	 5vOqGhP6Ct4xeX8/NLogaR+MxPQEn2aujlF2UZwyU6IMy2grKWlPtVtw7WrNR5L4aD8aG
	 qXVP3ErIdHBFWxG4rlsOJUxP/DXAn/x27FDZpLk84qmHC0++AAc+7WvZO17yz+fIuja1L
	 tls7o1XWUCR1JzqFTZSerMa3yItrOlZKCoU6gh3NU5e2vn+R846Zjqurma/f83RGa8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOmrJL5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1600B606A325;
	Sun, 29 Nov 2026 12:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOmrJL5L
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B526F1F000C1;
	Sun, 29 Nov 2026 12:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956061;
	bh=cI2OoVrcd9uPUMrapeeL2g7pOqQiuDqmSF/l1UNbdIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NOmrJL5LaCdZRwnTpywlAF2duLgINIzYimOOfRWNgKu5xH1W1wPGas/6C0lL/6hfL
	 zV1sdDbU17NTPIBFQwBY1UiSqBXY+39+8tWPbtGS4FqMfAMEhi8DzI0146zUBpGzh3
	 n0708VsWd115Y2tQKumu6NVZpnxDGV265A6YPMcac7yIC3tcUj7+FKU6HpmelJpzeD
	 20WwzA53bDNQzppwEK0CcMrdPSK+vKQq7UgquK9FApQa/U3pLsA4akxxUBHFiDLO+K
	 0ky9xI3vnPHU5vDzNW+NBrq0/hJgu8/oU6M/6lvbYpn1ZH4qbloKR8L29y+PTtJmiG
	 EpX7uYdJ9Q+0g==
Date: Sun, 29 Nov 2026 14:40:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: dm-devel@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Biggers <ebiggers@kernel.org>,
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
	Sumit Garg <sumit.garg@kernel.org>,
	Matthew Garrett <mjg59@srcf.ucam.org>
Subject: Re: [PATCH v6 00/18] KEYS: trusted: asymmetric keys
Message-ID: <awwdWqdVFkmxHFk0@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
 <awwZUkqkzxLZ-LZy@kernel.org>
 <awwcjBTPDZtHJunO@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awwcjBTPDZtHJunO@kernel.org>

On Sun, Nov 29, 2026 at 02:37:36PM +0200, Jarkko Sakkinen wrote:
> On Sun, Nov 29, 2026 at 02:23:50PM +0200, Jarkko Sakkinen wrote:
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
> > > 
> > > Earlier iterations ([2], [3]) added a separate subtype under
> > > key_type_asymmetric. Instead, factor public-key keyctl dispatch behind
> > > CONFIG_KEYCTL_PKEY and wire optional asymmetric callbacks onto
> > > key_type_trusted, reusing trusted-key backend selection, authorization
> > > options, and TPM2 HMAC bus sessions without enabling software asymmetric
> > > private-key operations (CONFIG_ASYMMETRIC_KEY_PKEY). Prerequisite
> > > tpm2-sessions and tpm-buf cleanups from [4] are folded in.
> > > 
> > > [1] https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> > > [2] https://lore.kernel.org/linux-integrity/20240520184727.22038-1-jarkko@kernel.org/
> > > [3] https://lore.kernel.org/all/20200518172704.29608-1-prestwoj@gmail.com/
> > > [4] https://lore.kernel.org/linux-integrity/20261116005105.1573016-1-jarkko@kernel.org/
> > > 
> > > CHANGES
> > > =======
> > > 
> > > v6:
> > > - docs: Move asymmetric trusted-key documentation into modular
> > >   kernel-doc sections and struct/callback comments in
> > >   include/keys/trusted-type.h, include/keys/trusted_tpm.h,
> > >   trusted_core.c, and trusted_tpm2.c, including a UEFI Secure Boot MOK
> > >   provisioning and signing example, and include them from
> > >   Documentation/security/keys/trusted-encrypted.rst.
> > > - Describe motivation and add base-commit metadata.
> > > 
> > > v5:
> > > - tpm / trusted: Fold in the tpm2-sessions and fallible tpm_buf_read*()
> > >   patches [4] (adding Jonathan McDowell's Reviewed-by to "tpm2-sessions:
> > >   Drop TPM2_NAME_SIZE"), resolve handle names with tpm2_read_public(),
> > >   and replace the custom tpm2_read_*() / tpm2_skip_bytes() helpers with
> > >   tpm_buf_read_u{16,32}() in tpm2_asym_parse_*_public().
> > > - trusted: Split "KEYS: trusted: Add asymmetric key support for TPM2"
> > >   into a framework patch ("KEYS: trusted: Add asymmetric key
> > >   operations", adding optional asym_* callbacks on struct
> > >   trusted_key_ops and HAVE_TRUSTED_KEYS_ASYMMETRIC) and the TPM2 backend
> > >   patch.
> > > - trusted: Move "KEYS: trusted: Validate public_len before reading key
> > >   attributes" to patch 01/18 and add the Fixes tag for e5fb5d2c5a03.
> > > 
> > > v4:
> > > - KEYS: Turn CONFIG_KEYCTL_PKEY into a hidden helper symbol selected per
> > >   subsystem: add off-by-default CONFIG_ASYMMETRIC_KEY_PKEY for software
> > >   asymmetric keys, and switch TURRIS_SIGNING_KEY,
> > >   TURRIS_OMNIA_MCU_KEYCTL, and TURRIS_MOX_RWTM_KEYCTL from
> > >   CONFIG_ASYMMETRIC_KEY_TYPE to CONFIG_KEYCTL_PKEY (remaining default y).
> > > - trusted: Default CONFIG_TRUSTED_KEYS_ASYMMETRIC to y and select
> > >   CONFIG_KEYCTL_PKEY.
> > > - trusted: Split "KEYS: trusted: Factor out TPM2 blob loading" into
> > >   separate patches for public_len bounds checking, the private backend
> > >   pointer in trusted_key_payload, and TPM2 blob loading.
> > > 
> > > v3:
> > > - KEYS: Move CONFIG_KEYCTL_PKEY factoring to the beginning of the series
> > >   and make it an off-by-default prompt instead of selecting it from
> > >   CONFIG_ASYMMETRIC_KEY_TYPE.
> > > - trusted: Make CONFIG_TRUSTED_KEYS_ASYMMETRIC depend on
> > >   CONFIG_KEYCTL_PKEY instead of selecting it.
> > > - trusted: Use unsigned int instead of u16 for data_len and min_len in
> > >   tpm2_unseal_cmd().
> > > - asn1: The reason for not supporting implicit tags was that it follows
> > >   what other functions do in asn1_encoder.c, and is that way coherent.
> > > 
> > > v2:
> > > - lib/asn1_encoder: Remove unreachable !bytes_len branch in
> > >   asn1_encode_integer_bytes().
> > > - tpm: Bounds-check ECC coordinates, defer state updates until after
> > >   validation, and verify subsequent TPM2_RH_NULL primaries against
> > >   chip->null_key_name in tpm2_parse_create_primary().
> > > - trusted: Reject trailing or truncated TPM2B bytes in tpm2_key_decode() so
> > >   tpm2_load_cmd() and tpm2_asym_load() pass the same blob length.
> > > - trusted: Avoid 32-bit param_size wraparound in tpm2_asym_rsa_decrypt()
> > >   and tpm2_asym_parse_signature().
> > > 
> > > VERSIONS
> > > ========
> > > 
> > > v5: https://lore.kernel.org/keyrings/20261127055602.2357884-1-jarkko@kernel.org/
> > > v4: https://lore.kernel.org/keyrings/20261126205021.2200819-1-jarkko@kernel.org/
> > > v3: https://lore.kernel.org/keyrings/20261125180616.1854753-1-jarkko@kernel.org/
> > > v2: https://lore.kernel.org/keyrings/20261124194043.1651679-1-jarkko@kernel.org/
> > > v1: https://lore.kernel.org/keyrings/20261124120044.1481752-1-jarkko@kernel.org/
> > > 
> > > Cc: dm-devel@lists.linux.dev
> > > Cc: keyrings@vger.kernel.org
> > > Cc: linux-crypto@vger.kernel.org
> > > Cc: linux-doc@vger.kernel.org
> > > Cc: linux-integrity@vger.kernel.org
> > > Cc: linux-kernel@vger.kernel.org
> > > Cc: linux-security-module@vger.kernel.org
> > > Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > Cc: Alasdair Kergon <agk@redhat.com>
> > > Cc: Andrew Morton <akpm@linux-foundation.org>
> > > Cc: Benjamin Marzinski <bmarzins@redhat.com>
> > > Cc: David Gstir <david@sigma-star.at>
> > > Cc: David Howells <dhowells@redhat.com>
> > > Cc: David Laight <david.laight.linux@gmail.com>
> > > Cc: "David S. Miller" <davem@davemloft.net>
> > > Cc: David Woodhouse <dwmw2@infradead.org>
> > > Cc: Eric Biggers <ebiggers@kernel.org>
> > > Cc: Herbert Xu <herbert@gondor.apana.org.au>
> > > Cc: Ignat Korchagin <ignat@linux.win>
> > > Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
> > > Cc: James Morris <jmorris@namei.org>
> > > Cc: James Prestwood <prestwoj@gmail.com>
> > > Cc: Jarkko Sakkinen <jarkko@kernel.org>
> > > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > > Cc: Jonathan Corbet <corbet@lwn.net>
> > > Cc: Jonathan McDowell <noodles@meta.com>
> > > Cc: Lukas Wunner <lukas@wunner.de>
> > > Cc: Marek Behún <kabel@kernel.org>
> > > Cc: Mike Snitzer <snitzer@kernel.org>
> > > Cc: Mikulas Patocka <mpatocka@redhat.com>
> > > Cc: Mimi Zohar <zohar@linux.ibm.com>
> > > Cc: Paul Moore <paul@paul-moore.com>
> > > Cc: Peter Huewe <peterhuewe@gmx.de>
> > > Cc: Randy Dunlap <rdunlap@infradead.org>
> > > Cc: "Serge E. Hallyn" <serge@hallyn.com>
> > > Cc: Shuah Khan <skhan@linuxfoundation.org>
> > > Cc: Sumit Garg <sumit.garg@kernel.org>
> > > 
> > > Jarkko Sakkinen (18):
> > >   KEYS: trusted: Validate public_len before reading key attributes
> > >   KEYS: Factor out KEYCTL_PKEY
> > >   tpm2-sessions: Drop TPM2_NAME_SIZE
> > >   KEYS: trusted: Open code tpm2_buf_append_auth()
> > >   KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
> > >   tpm2-sessions: Re-orchestrate tpm2_read_public() use
> > >   tpm-buf: Make tpm_buf_read*() fallible
> > >   KEYS: trusted: Allow ASN.1 TPM2 sealed data shorter than MIN_KEY_SIZE
> > >   lib/asn1_encoder: Add asn1_encode_integer_bytes()
> > >   tpm: Export tpm2_create_primary()
> > >   tpm: Add persistent hierarchies to tpm2_create_primary()
> > >   KEYS: trusted: Extend TPMKey support
> > >   KEYS: trusted: Reject zero-length keys in symmetric consumers
> > >   KEYS: trusted: Add private backend data to trusted_key_payload
> > >   KEYS: trusted: Factor out TPM2 blob loading
> > >   KEYS: trusted: Add asymmetric key operations
> > >   KEYS: trusted: Add asymmetric key support for TPM2
> > >   docs: trusted-encrypted: Document asymmetric trusted keys
> > > 
> > >  .../security/keys/trusted-encrypted.rst       |   77 +-
> > >  crypto/af_alg.c                               |    2 +
> > >  crypto/asymmetric_keys/Kconfig                |   11 +
> > >  crypto/asymmetric_keys/asymmetric_keys.h      |    2 +
> > >  crypto/asymmetric_keys/asymmetric_type.c      |    4 +
> > >  drivers/char/tpm/Kconfig                      |    2 +-
> > >  drivers/char/tpm/tpm-buf.c                    |   56 +-
> > >  drivers/char/tpm/tpm-sysfs.c                  |    2 +-
> > >  drivers/char/tpm/tpm2-cmd.c                   |    9 +-
> > >  drivers/char/tpm/tpm2-sessions.c              |  523 +++---
> > >  drivers/firmware/Kconfig                      |    1 -
> > >  drivers/md/dm-crypt.c                         |    2 +-
> > >  drivers/platform/cznic/Kconfig                |    3 +-
> > >  include/keys/trusted-type.h                   |   67 +-
> > >  include/keys/trusted_tpm.h                    |   45 +-
> > >  include/linux/asn1_encoder.h                  |    3 +
> > >  include/linux/tpm.h                           |   20 +-
> > >  include/linux/tpm_buf.h                       |    6 +-
> > >  include/linux/tpm_command.h                   |   13 +
> > >  lib/asn1_encoder.c                            |   56 +
> > >  security/keys/Kconfig                         |    3 +
> > >  security/keys/Makefile                        |    2 +-
> > >  .../keys/encrypted-keys/masterkey_trusted.c   |    5 +
> > >  security/keys/internal.h                      |    2 +-
> > >  security/keys/keyctl.c                        |    2 +-
> > >  security/keys/trusted-keys/Kconfig            |   15 +
> > >  security/keys/trusted-keys/tpm2key.asn1       |   19 +
> > >  security/keys/trusted-keys/trusted_core.c     |  141 +-
> > >  security/keys/trusted-keys/trusted_tpm1.c     |   24 +
> > >  security/keys/trusted-keys/trusted_tpm2.c     | 1467 +++++++++++++++--
> > >  30 files changed, 2159 insertions(+), 425 deletions(-)
> > > 
> > > 
> > > base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
> > > prerequisite-patch-id: 6b9f0c26cb5c2290d5a2a78c18ccf225b09a6bbb
> > > prerequisite-patch-id: 0f71199bbbbaf9fe1fa82afb1926b452c493532e
> > > prerequisite-patch-id: 97be79eb77addef7282d5cb9966c4208cf0e965e
> > > prerequisite-patch-id: 4517a290b914c1a79717aece49041479eca4b399
> > > prerequisite-patch-id: 0b49963321abe30437c8e82ffd64fa235c9746bd
> > > --
> > > 2.47.3
> > > 
> > > 
> > 
> > Cc: Matthew Garrett <mjg59@srcf.ucam.org>
> > 
> > This has some intersection to lockdown-hibernate mostly doing likely
> > useful initial shoehorning in terms of exporting functions and stuff.
> 
> One idea (unconsidered) that actually came to mind right now is that
> could tpm2-sessions and hibernate use in-kernel trusted key instance
> if it provided asymmetric operations. Not a suggestion just writing
> this down.

What I plan to do right after this patch set is to enable policy
command parsing and execution from TPMKey files. Doing that in 
the scope of this initial work would be too big leap but that's
the obvious next thing (for both keyedhash and asymmetric trusted
keys).

Br, Jarkko
