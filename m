Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046933;
	b=IXFaJKvlm+HqYufFnwduIqnG4ALJyKo76VC9OHCwPzXLWUGcrcvjN7zSY6okzMBQaL2L
	 Y0Q5ea0FxwCi7AhNYXawHrp5hWu14RMpuWbMumZKvkiRXkXud+UOi2iGAscAikwS7+CNT
	 4l0tn6Cg+5qFwJe5+Jc9erfjfYs2zPhuctObQtZBrZOdg/6j3yMCHXIngqCEBcoDaoWjA
	 Tpkf/W8H3Uu+zCS9x5F8qzYwV2bRhevDpsje8mp0t0wyBczKe17gqBmt8UKA8UuD7dUgT
	 1quhpk5sTm7D0O65uVtKftMIGL0isKCY5eC4r5nn4utONt8DOpkSMTWL1/YLmGm8jNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046933;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=cGuRg82yZm0BYwkVZsoIBZtnSUfdfvGVfwsdjGGOkKc=;
	b=UP+1g76oRKbIqKo8SPHc20Nd5u9NVcOaAzezNQ1ZxNSp1UrFpRln7PidMgYVtZVLCkGn
	 MeGU+FMxa+11Z+7KQd97ydLRDHmjSsTG7owoVStWcRHkw1oWmpJmELjWINMjAKgv4ysI/
	 Yp5xKdqoC/yLQ9MXChM7BEZ1I4S0PE4QuvPXbXY9DYUFjvWdGxSY1LTp/UgHXhIFy4NxI
	 6CuNo8flTVgZnDLc4Ld78if8th8jq463STMxEq2eUvCuJTQQuY1ienrzN9ENwAxfISyaI
	 HMgHigsyGr4bZAGxAKPabfkP7EJuTS0xvxrdB8vM7y3Ku1A77+nygft7x6EXh8SidCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=Ar7abKnc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6FE606A338
	for <dm-devel@lists.linux.dev>; Wed, 23 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=Ar7abKnc
ARC-Seal: i=1; a=rsa-sha256; t=1798046926; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UOSIlbVzMvY0+oU03ofI8VJaRhS7bVJnh8vkM0qirDywr9tRwffHZxWDnOiRUYWh1potuto+SZlbep8NWNTqouCNAXB5iItPMkfaCEIj7920pgP0+eF8UC21t+F3+VyXowgHUHeiMQJAhhiNLDx7Tc7HAh97dO4bPxgROtwBCVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798046926; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cGuRg82yZm0BYwkVZsoIBZtnSUfdfvGVfwsdjGGOkKc=; 
	b=m0TG209AepTQf8M25Yl0k0duIqXhhZQ1UPo5UxfpyI8dv8tcQRtfqv60V5sZtCuEofZFhr5PDOTtDFvOkPRoEqvWTD7RfZN08pm5Et1ngiGmi5M5YeAqRWAHHLmYonPQ9Ut8anlcNxhNFhscWz1PmOP7VAAfzYVzPb55XCX+j3Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=Ar7abKncTzgEyLjWMs/RLdrbfwO5eSxIBigWQF4QP+n/5urBHAj0rrfiPLdUf7E7vbvaDOEjgPUVPRka8Cy/kyLI/0nRFUOsdOuUSfZisx+XItllvVATX9LJ4jf5o2vk2z/vcVZuP0Mpejs9jb42cIasR98igNzvvtARKPirrM4=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=cGuRg82yZm0BYwkVZsoIBZtnSUfdfvGVfwsdjGGOkKc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179804692395144.64101641601633;
	Wed, 23 Dec 2026 09:28:43 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Milan Broz <gmazyland@gmail.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] crypto: Remove the obsolete block ciphers
Date: Wed, 23 Dec 2026 09:28:33 -0800
Message-ID: <cover.1798010647.git.laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

The block ciphers under CRYPTO_USER_API_ENABLE_OBSOLETE have no user in
the kernel. This patch series removes Anubis, Khazad, SEED, TEA, XTEA
and XETA. As there will be no obsolete ciphers left, the last patch in
this series removes the option itself.

I found no program that uses them. dm-crypt accepts any cipher the kernel
has so volumes using them are possible.

I found one report from 2023 of an Anubis volume. Details are in the
notes of patch 1.

Debian, Ubuntu, Fedora, RHEL, SUSE, Arch, Alpine, CachyOS, Chimera and
Gentoo's distribution kernel turn the option off. Azure Linux, Photon
and Manjaro do not build the ciphers.

Oracle's UEK, NixOS, Void, Deepin and Armbian do build them.

I built each patch with allmodconfig on arm64 and x86_64. I booted both
architectures before and after the series with KASAN, lockdep and the
crypto self-tests. I did not see any reports. Afterwards AF_ALG (with
af_alg_restrict=0) and dm-crypt no longer find the removed ciphers.

I used an LLM for research, the initial code, tests and reviews.

Laveesh Bansal (5):
  crypto: anubis - Remove the Anubis cipher
  crypto: khazad - Remove the Khazad cipher
  crypto: seed - Remove the SEED cipher
  crypto: tea - Remove the TEA, XTEA and XETA ciphers
  crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE

 arch/arm/configs/dove_defconfig             |   1 -
 arch/arm/configs/pxa_defconfig              |   4 -
 arch/arm/configs/spitz_defconfig            |   3 -
 arch/loongarch/configs/loongson32_defconfig |   4 -
 arch/loongarch/configs/loongson64_defconfig |   4 -
 arch/m68k/configs/amiga_defconfig           |   4 -
 arch/m68k/configs/apollo_defconfig          |   4 -
 arch/m68k/configs/atari_defconfig           |   4 -
 arch/m68k/configs/bvme6000_defconfig        |   4 -
 arch/m68k/configs/hp300_defconfig           |   4 -
 arch/m68k/configs/mac_defconfig             |   4 -
 arch/m68k/configs/multi_defconfig           |   4 -
 arch/m68k/configs/mvme147_defconfig         |   4 -
 arch/m68k/configs/mvme16x_defconfig         |   4 -
 arch/m68k/configs/q40_defconfig             |   4 -
 arch/m68k/configs/sun3_defconfig            |   4 -
 arch/m68k/configs/sun3x_defconfig           |   4 -
 arch/mips/configs/bigsur_defconfig          |   4 -
 arch/mips/configs/decstation_defconfig      |   4 -
 arch/mips/configs/decstation_r4k_defconfig  |   4 -
 arch/mips/configs/fuloong2e_defconfig       |   1 -
 arch/mips/configs/gpr_defconfig             |   3 -
 arch/mips/configs/ip22_defconfig            |   4 -
 arch/mips/configs/ip27_defconfig            |   4 -
 arch/mips/configs/ip32_defconfig            |   3 -
 arch/mips/configs/malta_defconfig           |   3 -
 arch/mips/configs/malta_kvm_defconfig       |   3 -
 arch/mips/configs/malta_qemu_32r6_defconfig |   3 -
 arch/mips/configs/maltaaprp_defconfig       |   3 -
 arch/mips/configs/maltasmvp_defconfig       |   3 -
 arch/mips/configs/maltasmvp_eva_defconfig   |   3 -
 arch/mips/configs/maltaup_defconfig         |   3 -
 arch/mips/configs/maltaup_xpa_defconfig     |   3 -
 arch/mips/configs/mtx1_defconfig            |   3 -
 arch/mips/configs/rm200_defconfig           |   3 -
 arch/powerpc/configs/g5_defconfig           |   3 -
 arch/powerpc/configs/pmac32_defconfig       |   3 -
 arch/powerpc/configs/powernv_defconfig      |   3 -
 arch/powerpc/configs/ppc64e_defconfig       |   3 -
 arch/powerpc/configs/ppc6xx_defconfig       |   4 -
 arch/s390/configs/debug_defconfig           |   4 -
 arch/s390/configs/defconfig                 |   4 -
 arch/sh/configs/sh2007_defconfig            |   4 -
 arch/sh/configs/titan_defconfig             |   3 -
 arch/sparc/configs/sparc64_defconfig        |   4 -
 crypto/Kconfig                              |  70 --
 crypto/Makefile                             |   4 -
 crypto/anubis.c                             | 699 ----------------
 crypto/khazad.c                             | 876 --------------------
 crypto/seed.c                               | 469 -----------
 crypto/tcrypt.c                             |  25 -
 crypto/tea.c                                | 262 ------
 crypto/testmgr.c                            |  42 -
 crypto/testmgr.h                            | 310 -------
 54 files changed, 2913 deletions(-)
 delete mode 100644 crypto/anubis.c
 delete mode 100644 crypto/khazad.c
 delete mode 100644 crypto/seed.c
 delete mode 100644 crypto/tea.c


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0

